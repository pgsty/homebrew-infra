# typed: strict
# frozen_string_literal: true

require_relative "../scripts/update-formulae"
require "tmpdir"

# Dependency-free regression checks for the release catalog and formula markers.
class UpdateFormulaeTest
  def initialize
    @assertions = 0
  end

  def run
    tests = self.class.instance_methods(false).grep(/^test_/).sort
    tests.each { |test| public_send(test) }
    puts "#{tests.length} tests, #{@assertions} assertions passed"
  end

  def configs
    PgstyInfra::Catalog.configs.to_h { |config| [config.name, config] }
  end

  def platform(key)
    PgstyInfra::PLATFORMS.find { |candidate| candidate.key == key }
  end

  def test_catalog_contains_the_release_formula_set
    expected = %w[
      agentsview alertmanager barn blackbox-exporter headscale kafka-exporter kes loki-canary mcli mongodb-exporter
      mtail mysqld-exporter nginx-exporter pg-exporter pg-timetable pgbackrest-exporter pgbot pgext pggo pgschema
      pgterm pig pushgateway redis-exporter rustfs
      sabiql silo silo-console sow sql-studio stalwart tigerbeetle tigerfs vector victoria-metrics-cluster
      victoria-traces vip-manager vlutils vmutils zfs-exporter
    ]
    assert_equal expected.sort, configs.keys.sort
  end

  def test_timestamp_release_mapping
    silo = configs.fetch("silo")
    tag = "RELEASE.2026-08-06T00-00-00Z"

    assert_equal "2026-08-06T00-00-00Z", silo.version_for(tag)
    assert_equal "silo_20260806000000.0.0_darwin_arm64.tar.gz",
                 silo.asset_name(tag, platform("darwin_arm64"))
  end

  def test_semver_release_mapping
    pig = configs.fetch("pig")
    tag = "v1.8.0"

    assert_equal "1.8.0", pig.version_for(tag)
    assert_equal "pig-v1.8.0.linux-amd64.tar.gz", pig.asset_name(tag, platform("linux_amd64"))
  end

  def test_barn_release_mapping_uses_stable_versions
    barn = configs.fetch("barn")

    assert !barn.allow_prerelease
    assert_equal "1.0.0", barn.version_for("v1.0.0")
    assert_equal "barn_1.0.0_darwin_arm64.tar.gz",
                 barn.asset_name("v1.0.0", platform("darwin_arm64"))
  end

  def test_release_selector_uses_versions_instead_of_publication_order
    client = PgstyInfra::GitHubClient.new(token: "test")
    cases = {
      "loki-canary" => [%w[v3.6.20 v3.7.9 v3.7.10 v3.6.19], "v3.7.10"],
      "tigerbeetle" => [%w[0.16.99 0.17.9 0.17.10], "0.17.10"],
      "mcli"        => [%w[RELEASE.2026-10-26T00-00-00Z RELEASE.2026-11-09T00-00-00Z],
                        "RELEASE.2026-11-09T00-00-00Z"],
      "pgext"       => [%w[v1.5.0+build.2 v1.5.1 v1.5.0+build.10], "v1.5.1"],
    }
    cases.each do |name, (tags, expected)|
      client.define_singleton_method(:get_json) do |_uri|
        tags.map { |tag| { "tag_name" => tag, "assets" => [{}] } }
      end
      assert_equal expected, client.latest_release(configs.fetch(name)).fetch("tag_name")
    end

    config = configs.fetch("barn").dup
    config.allow_prerelease = true
    client.define_singleton_method(:get_json) do |_uri|
      [
        { "tag_name" => "v1.1.0-rc.2", "prerelease" => true, "assets" => [{}] },
        { "tag_name" => "v1.1.0", "assets" => [{}] },
        { "tag_name" => "v1.1.0-rc.10", "prerelease" => true, "assets" => [{}] },
      ]
    end
    assert_equal "v1.1.0", client.latest_release(config).fetch("tag_name")
  end

  def test_barn_release_selector_excludes_future_prereleases_and_drafts
    config = configs.fetch("barn")
    client = PgstyInfra::GitHubClient.new(token: "test")
    client.define_singleton_method(:get_json) do |_uri|
      [
        { "tag_name" => "v1.1.0", "draft" => true, "prerelease" => false, "assets" => [{}] },
        { "tag_name" => "v1.1.0-rc.1", "draft" => false, "prerelease" => true, "assets" => [{}] },
        { "tag_name" => "v1.0.0", "draft" => false, "prerelease" => false, "assets" => [{}] },
      ]
    end

    assert_equal "v1.0.0", client.latest_release(config).fetch("tag_name")
  end

  def test_release_selector_skips_an_assetless_release
    config = configs.fetch("pgbackrest-exporter")
    complete_assets = PgstyInfra::PLATFORMS.map do |candidate|
      asset_name = config.asset_name("v0.24.0", candidate)
      {
        "name"                 => asset_name,
        "browser_download_url" => "https://github.com/#{config.repo}/releases/download/v0.24.0/#{asset_name}",
      }
    end
    client = PgstyInfra::GitHubClient.new(token: "test")
    client.define_singleton_method(:get_json) do |_uri|
      [
        {
          "tag_name"   => "v0.25.0",
          "draft"      => false,
          "prerelease" => false,
          "assets"     => [],
        },
        {
          "tag_name"   => "v0.24.0",
          "draft"      => false,
          "prerelease" => false,
          "assets"     => complete_assets,
        },
      ]
    end

    assert_equal "v0.24.0", client.latest_release(config).fetch("tag_name")

    client = PgstyInfra::GitHubClient.new(token: "test")
    client.define_singleton_method(:get_json) do |_uri|
      [
        { "tag_name" => "v0.25.0", "assets" => complete_assets.first(1) },
        { "tag_name" => "v0.24.0", "assets" => complete_assets },
      ]
    end
    # A partial upload must reach the strict platform checks, not fall back.
    assert_equal "v0.25.0", client.latest_release(config).fetch("tag_name")

    client = PgstyInfra::GitHubClient.new(token: "test")
    client.define_singleton_method(:get_json) do |_uri|
      [{ "tag_name" => "v0.25.0", "assets" => [] }]
    end
    begin
      client.latest_release(config)
      raise "Expected a repository with only empty Releases to reject the update"
    rescue PgstyInfra::Error => e
      assert e.message.include?("no eligible release found")
    end
  end

  def test_formula_files_match_the_release_catalog
    root = File.expand_path("..", __dir__)
    formulae = Dir[File.join(root, "Formula", "*.rb")].map { |path| File.basename(path, ".rb") }

    assert_equal [], formulae.sort - configs.keys.sort
    assert_equal [], configs.keys - formulae
  end

  def test_raw_console_assets_are_marked_nounzip
    console = configs.fetch("silo-console")

    assert console.nounzip
    assert_equal "silo-console-darwin-amd64",
                 console.asset_name("v2.2.1", platform("darwin_amd64"))
  end

  def test_all_formulae_exclude_prereleases
    accepting = configs.values.select(&:allow_prerelease).map(&:name)

    assert_equal [], accepting
  end

  def test_only_timestamp_formulae_always_need_explicit_versions
    explicit = configs.values.select(&:explicit_version).map(&:name).sort

    assert_equal %w[kes mcli silo], explicit
  end

  def test_opted_in_prerelease_renders_an_explicit_version
    config = configs.fetch("barn").dup
    config.allow_prerelease = true
    tag = "v0.9.2-next"
    assets = PgstyInfra::PLATFORMS.map do |platform|
      name = config.asset_name(tag, platform)
      {
        "name"                 => name,
        "browser_download_url" => "https://github.com/#{config.repo}/releases/download/#{tag}/#{name}",
        "digest"               => "sha256:#{"a" * 64}",
      }
    end
    client = PgstyInfra::GitHubClient.new(token: "test")
    client.define_singleton_method(:latest_release) { |_config| { "tag_name" => tag, "assets" => assets } }
    source = File.read(File.expand_path("../Formula/barn.rb", __dir__))

    Dir.mktmpdir do |root|
      Dir.mkdir(File.join(root, "Formula"))
      path = File.join(root, "Formula", "barn.rb")
      File.write(path, source)
      updater = PgstyInfra::FormulaUpdater.new(root:, client:)
      _, content, rendered_tag = updater.render(config)

      assert_equal tag, rendered_tag
      # Homebrew otherwise infers "64" from prerelease archive filenames.
      assert_equal ["0.9.2-next"], content.scan(/^  version "([^"]+)"$/).flatten
      assets.each do |asset|
        assert_equal 1, content.scan(asset.fetch("browser_download_url")).length
      end
      assert_equal source, File.read(path)

      File.write(path, content)
      tag = "v0.9.2"
      assets = assets.map do |asset|
        asset.transform_values { |value| value.gsub("0.9.2-next", "0.9.2") }
      end
      _, stable_content, stable_tag = updater.render(config)
      assert_equal tag, stable_tag
      assert_equal [], stable_content.scan(/^  version "([^"]+)"$/)
      assets.each do |asset|
        assert_equal 1, stable_content.scan(asset.fetch("browser_download_url")).length
      end
      assert_equal content, File.read(path)
    end
  end

  def test_universal_release_updates_both_macos_branches_and_requires_linux_assets
    config = configs.fetch("tigerbeetle")
    tag = "0.99.0"
    names = %w[tigerbeetle-universal-macos.zip tigerbeetle-aarch64-linux.zip tigerbeetle-x86_64-linux.zip]
    assets = names.each_with_index.map do |name, index|
      digest = (index + 1).to_s * 64
      {
        "name"                 => name,
        "browser_download_url" => "https://github.com/tigerbeetle/tigerbeetle/releases/download/#{tag}/#{name}",
        "digest"               => "sha256:#{digest}",
      }
    end
    release = { "tag_name" => tag, "assets" => assets }
    client = PgstyInfra::GitHubClient.new(token: "test")
    client.define_singleton_method(:latest_release) { |_config| release }
    source = File.read(File.expand_path("../Formula/tigerbeetle.rb", __dir__))

    Dir.mktmpdir do |root|
      Dir.mkdir(File.join(root, "Formula"))
      path = File.join(root, "Formula", "tigerbeetle.rb")
      File.write(path, source)
      updater = PgstyInfra::FormulaUpdater.new(root:, client:)
      rendered_path, content, rendered_tag = updater.render(config)

      assert_equal path, rendered_path
      assert_equal tag, rendered_tag
      assert_equal 2, content.scan(assets[0].fetch("browser_download_url")).length
      assert_equal 2, content.scan("sha256 \"#{"1" * 64}\"").length
      assets.drop(1).each do |asset|
        assert_equal 1, content.scan(asset.fetch("browser_download_url")).length
      end

      assets.delete_at(1)
      begin
        updater.render(config)
        raise "Expected missing Linux arm64 asset to reject the update"
      rescue PgstyInfra::Error => e
        assert e.message.include?("tigerbeetle-aarch64-linux.zip")
      end
      assert_equal source, File.read(path)
    end
  end

  def test_each_formula_has_exactly_its_declared_platforms
    root = File.expand_path("..", __dir__)
    exceptions = {
      "rustfs"      => %w[darwin_arm64 linux_arm64 linux_amd64],
      "vector"      => %w[darwin_arm64 linux_arm64 linux_amd64],
      "vip-manager" => %w[linux_arm64 linux_amd64],
    }

    configs.each_value do |config|
      source = File.read(File.join(root, "Formula", "#{config.name}.rb"))
      expected = exceptions.fetch(config.name, PgstyInfra::PLATFORMS.map(&:key))
      assert_equal expected, config.supported_platforms.map(&:key)
      assert_equal expected.sort, source.scan(/# update: (\S+)/).flatten.sort, "#{config.name} platform markers"
    end
  end

  def test_ci_host_selection
    {
      "arm64-darwin20"   => %w[vip-manager],
      "aarch64-linux"    => [],
      "x86_64-linux-gnu" => [],
    }.each do |host, expected|
      target = PgstyInfra.host_platform(host)
      excluded = configs.values.reject { |config| config.supported_platforms.include?(target) }
      assert_equal expected, excluded.map(&:name).sort
    end
  end

  def test_victoriametrics_formulae_share_one_release_per_run
    client = PgstyInfra::GitHubClient.new(token: "test")
    requests = []
    client.define_singleton_method(:get_json) do |uri|
      requests << uri.path
      [{ "tag_name" => "v1.0.#{requests.length}", "assets" => [{}] }]
    end

    %w[vmutils victoria-metrics-cluster vlutils].zip(%w[v1.0.1 v1.0.1 v1.0.2]).each do |name, tag|
      assert_equal tag, client.latest_release(configs.fetch(name)).fetch("tag_name")
    end
    assert_equal %w[/repos/VictoriaMetrics/VictoriaMetrics/releases /repos/VictoriaMetrics/VictoriaLogs/releases],
                 requests
  end

  def test_releases_require_every_supported_asset
    releases = {
      "rustfs"                   => ["9.8.7", %w[
        rustfs-macos-aarch64-v9.8.7.zip
        rustfs-linux-aarch64-musl-v9.8.7.zip
        rustfs-linux-x86_64-musl-v9.8.7.zip
      ]],
      "tigerfs"                  => ["v9.8.7", %w[
        tigerfs_Darwin_arm64.tar.gz
        tigerfs_Darwin_x86_64.tar.gz
        tigerfs_Linux_arm64.tar.gz
        tigerfs_Linux_x86_64.tar.gz
      ]],
      "vector"                   => ["v9.8.7", %w[
        vector-9.8.7-arm64-apple-darwin.tar.gz
        vector-9.8.7-aarch64-unknown-linux-musl.tar.gz
        vector-9.8.7-x86_64-unknown-linux-musl.tar.gz
      ]],
      "victoria-metrics-cluster" => ["v9.8.7", %w[
        victoria-metrics-darwin-arm64-v9.8.7-cluster.tar.gz
        victoria-metrics-darwin-amd64-v9.8.7-cluster.tar.gz
        victoria-metrics-linux-arm64-v9.8.7-cluster.tar.gz
        victoria-metrics-linux-amd64-v9.8.7-cluster.tar.gz
      ]],
      "vip-manager"              => ["v9.8.7", %w[
        vip-manager_9.8.7_Linux_arm64.tar.gz
        vip-manager_9.8.7_Linux_x86_64.tar.gz
      ]],
      "vlutils"                  => ["v9.8.7", %w[
        vlutils-darwin-arm64-v9.8.7.tar.gz
        vlutils-darwin-amd64-v9.8.7.tar.gz
        vlutils-linux-arm64-v9.8.7.tar.gz
        vlutils-linux-amd64-v9.8.7.tar.gz
      ]],
      "vmutils"                  => ["v9.8.7", %w[
        vmutils-darwin-arm64-v9.8.7.tar.gz
        vmutils-darwin-amd64-v9.8.7.tar.gz
        vmutils-linux-arm64-v9.8.7.tar.gz
        vmutils-linux-amd64-v9.8.7.tar.gz
      ]],
    }
    client = PgstyInfra::GitHubClient.new(token: "test")
    updater = PgstyInfra::FormulaUpdater.new(root: File.expand_path("..", __dir__), client:)
    releases.each do |name, (tag, names)|
      config = configs.fetch(name)
      assert_equal names, config.supported_platforms.map { |platform| config.asset_name(tag, platform) }
      assets = names.map do |filename|
        {
          "name"                 => filename,
          "browser_download_url" => "https://github.com/#{config.repo}/releases/download/#{tag}/#{filename}",
          "digest"               => "sha256:#{"a" * 64}",
        }
      end
      release = { "tag_name" => tag, "assets" => assets }
      client.define_singleton_method(:latest_release) { |_config| release }
      _, content, = updater.render(config)
      assets.each do |missing|
        assert content.include?(missing.fetch("browser_download_url"))
        release["assets"] = assets - [missing]
        begin
          updater.render(config)
          raise "Expected missing #{missing.fetch("name")} to reject the update"
        rescue PgstyInfra::Error => e
          assert e.message.include?(missing.fetch("name"))
        end
      end
    end
  end

  private

  def assert(value, message = "Expected a truthy value")
    @assertions += 1
    raise message unless value
  end

  def assert_equal(expected, actual, message = nil)
    @assertions += 1
    return if expected == actual

    raise(message || "Expected #{expected.inspect}, got #{actual.inspect}")
  end
end

UpdateFormulaeTest.new.run
