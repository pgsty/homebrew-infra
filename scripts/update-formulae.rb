#!/usr/bin/env ruby
# typed: strict
# frozen_string_literal: true

require "digest"
require "json"
require "net/http"
require "open3"
require "optparse"
require "rubygems/version"
require "uri"

module PgstyInfra
  class Error < StandardError; end

  Platform = Struct.new(:key, :os, :arch, keyword_init: true) do
    def darwin?
      os == "darwin"
    end

    def amd64?
      arch == "amd64"
    end
  end
  FormulaConfig = Struct.new(
    :name,
    :repo,
    :tag_pattern,
    :allow_prerelease,
    :nounzip,
    :explicit_version,
    :version_proc,
    :asset_proc,
    :platforms,
    keyword_init: true,
  ) do
    def supported_platforms
      platforms || PLATFORMS
    end

    def version_for(tag)
      version_proc.call(tag)
    end

    def asset_name(tag, platform)
      asset_proc.call(tag, platform)
    end
  end

  PLATFORMS = [
    Platform.new(key: "darwin_arm64", os: "darwin", arch: "arm64"),
    Platform.new(key: "darwin_amd64", os: "darwin", arch: "amd64"),
    Platform.new(key: "linux_arm64", os: "linux", arch: "arm64"),
    Platform.new(key: "linux_amd64", os: "linux", arch: "amd64"),
  ].freeze

  def self.host_platform(host = RUBY_PLATFORM)
    os = host[/darwin|linux/]
    arch = case host
    when /arm64|aarch64/ then "arm64"
    when /x86_64|amd64/ then "amd64"
    end
    PLATFORMS.find { |platform| platform.os == os && platform.arch == arch } ||
      raise(Error, "unsupported platform: #{host}")
  end

  # Describes every release and asset-name contract managed by the tap.
  module Catalog
    module_function

    LINUX = PLATFORMS.reject(&:darwin?).freeze
    LINUX_AND_APPLE_SILICON = PLATFORMS.reject { |platform| platform.darwin? && platform.amd64? }.freeze

    TIMESTAMP_TAG = /\ARELEASE\.\d{4}-\d{2}-\d{2}T\d{2}-\d{2}-\d{2}Z\z/
    SEMVER_TAG = /\Av\d+\.\d+\.\d+(?:[-+][0-9A-Za-z.-]+)?\z/
    PLAIN_SEMVER_TAG = /\A\d+\.\d+\.\d+(?:[-+][0-9A-Za-z.-]+)?\z/

    def timestamp_version(tag)
      tag.delete_prefix("RELEASE.")
    end

    def semver_version(tag)
      tag.delete_prefix("v")
    end

    def plain_version(tag)
      tag
    end

    def timestamp_asset(binary)
      lambda do |tag, platform|
        timestamp = tag.scan(/\d/).join
        raise Error, "invalid timestamp release tag: #{tag}" if timestamp.length != 14

        "#{binary}_#{timestamp}.0.0_#{platform.os}_#{platform.arch}.tar.gz"
      end
    end

    def semver_asset(binary, separator: "_", version_prefix: "")
      lambda do |tag, platform|
        version = semver_version(tag)
        "#{binary}#{separator}#{version_prefix}#{version}#{separator}#{platform.os}#{separator}#{platform.arch}.tar.gz"
      end
    end

    def victoria_asset(binary, suffix: "")
      lambda do |tag, platform|
        "#{binary}-#{platform.os}-#{platform.arch}-#{tag}#{suffix}.tar.gz"
      end
    end

    def configs
      @configs ||= [
        FormulaConfig.new(
          name:             "silo",
          repo:             "pgsty/silo",
          tag_pattern:      TIMESTAMP_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: true,
          version_proc:     method(:timestamp_version),
          asset_proc:       timestamp_asset("silo"),
        ),
        FormulaConfig.new(
          name:             "mcli",
          repo:             "pgsty/mc",
          tag_pattern:      TIMESTAMP_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: true,
          version_proc:     method(:timestamp_version),
          asset_proc:       timestamp_asset("mcli"),
        ),
        FormulaConfig.new(
          name:             "silo-console",
          repo:             "pgsty/silo-console",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          true,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |_tag, platform|
            "silo-console-#{platform.os}-#{platform.arch}"
          end,
        ),
        FormulaConfig.new(
          name:             "kes",
          repo:             "pgsty/kes",
          tag_pattern:      TIMESTAMP_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: true,
          version_proc:     method(:timestamp_version),
          asset_proc:       timestamp_asset("kes"),
        ),
        FormulaConfig.new(
          name:             "pig",
          repo:             "pgsty/pig",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |tag, platform|
            "pig-#{tag}.#{platform.os}-#{platform.arch}.tar.gz"
          end,
        ),
        FormulaConfig.new(
          name:             "pgext",
          repo:             "pgsty/pgext",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |tag, platform|
            "pgext-#{tag}.#{platform.os}-#{platform.arch}.tar.gz"
          end,
        ),
        FormulaConfig.new(
          name:             "sow",
          repo:             "pgsty/sow",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       semver_asset("sow"),
        ),
        FormulaConfig.new(
          name:             "pg-exporter",
          repo:             "pgsty/pg_exporter",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |tag, platform|
            version = semver_version(tag)
            "pg_exporter-#{version}.#{platform.os}-#{platform.arch}.tar.gz"
          end,
        ),
        FormulaConfig.new(
          name:             "agentsview",
          repo:             "kenn-io/agentsview",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |tag, platform|
            "agentsview_#{semver_version(tag)}_#{platform.os}_#{platform.arch}.tar.gz"
          end,
        ),
        FormulaConfig.new(
          name:             "barn",
          repo:             "pgsty/barn",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |tag, platform|
            "barn_#{semver_version(tag)}_#{platform.os}_#{platform.arch}.tar.gz"
          end,
        ),
        FormulaConfig.new(
          name:             "alertmanager",
          repo:             "prometheus/alertmanager",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |tag, platform|
            "alertmanager-#{semver_version(tag)}.#{platform.os}-#{platform.arch}.tar.gz"
          end,
        ),
        FormulaConfig.new(
          name:             "blackbox-exporter",
          repo:             "prometheus/blackbox_exporter",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |tag, platform|
            "blackbox_exporter-#{semver_version(tag)}.#{platform.os}-#{platform.arch}.tar.gz"
          end,
        ),
        FormulaConfig.new(
          name:             "headscale",
          repo:             "juanfont/headscale",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          true,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |tag, platform|
            "headscale_#{semver_version(tag)}_#{platform.os}_#{platform.arch}"
          end,
        ),
        FormulaConfig.new(
          name:             "kafka-exporter",
          repo:             "danielqsj/kafka_exporter",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |tag, platform|
            "kafka_exporter-#{semver_version(tag)}.#{platform.os}-#{platform.arch}.tar.gz"
          end,
        ),
        FormulaConfig.new(
          name:             "loki-canary",
          repo:             "grafana/loki",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |_tag, platform|
            "loki-canary-#{platform.os}-#{platform.arch}.zip"
          end,
        ),
        FormulaConfig.new(
          name:             "mongodb-exporter",
          repo:             "percona/mongodb_exporter",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |tag, platform|
            "mongodb_exporter-#{semver_version(tag)}.#{platform.os}-#{platform.arch}.tar.gz"
          end,
        ),
        FormulaConfig.new(
          name:             "mtail",
          repo:             "jaqx0r/mtail",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |tag, platform|
            "mtail_#{semver_version(tag)}_#{platform.os}_#{platform.arch}.tar.gz"
          end,
        ),
        FormulaConfig.new(
          name:             "mysqld-exporter",
          repo:             "prometheus/mysqld_exporter",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |tag, platform|
            "mysqld_exporter-#{semver_version(tag)}.#{platform.os}-#{platform.arch}.tar.gz"
          end,
        ),
        FormulaConfig.new(
          name:             "nginx-exporter",
          repo:             "nginx/nginx-prometheus-exporter",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |tag, platform|
            "nginx-prometheus-exporter_#{semver_version(tag)}_#{platform.os}_#{platform.arch}.tar.gz"
          end,
        ),
        FormulaConfig.new(
          name:             "pgbackrest-exporter",
          repo:             "woblerr/pgbackrest_exporter",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |tag, platform|
            os = platform.darwin? ? "macos" : "linux"
            arch = platform.amd64? ? "x86_64" : "arm64"
            "pgbackrest_exporter-#{semver_version(tag)}-#{os}-#{arch}.tar.gz"
          end,
        ),
        FormulaConfig.new(
          name:             "pgschema",
          repo:             "pgplex/pgschema",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          true,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |tag, platform|
            "pgschema-#{semver_version(tag)}-#{platform.os}-#{platform.arch}"
          end,
        ),
        FormulaConfig.new(
          name:             "pg-timetable",
          repo:             "cybertec-postgresql/pg_timetable",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |_tag, platform|
            os = platform.darwin? ? "Darwin" : "Linux"
            arch = platform.amd64? ? "x86_64" : "arm64"
            "pg_timetable_#{os}_#{arch}.tar.gz"
          end,
        ),
        FormulaConfig.new(
          name:             "pushgateway",
          repo:             "prometheus/pushgateway",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |tag, platform|
            "pushgateway-#{semver_version(tag)}.#{platform.os}-#{platform.arch}.tar.gz"
          end,
        ),
        FormulaConfig.new(
          name:             "pgbot",
          repo:             "pgrundev/pgbot",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       semver_asset("pgbot"),
        ),
        FormulaConfig.new(
          name:             "pggo",
          repo:             "pgrundev/pggo",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       semver_asset("pggo"),
        ),
        FormulaConfig.new(
          name:             "pgterm",
          repo:             "pgrundev/pgterm",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       semver_asset("pgterm"),
        ),
        FormulaConfig.new(
          name:             "redis-exporter",
          repo:             "oliver006/redis_exporter",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |tag, platform|
            "redis_exporter-v#{semver_version(tag)}.#{platform.os}-#{platform.arch}.tar.gz"
          end,
        ),
        FormulaConfig.new(
          name:             "rustfs",
          repo:             "rustfs/rustfs",
          tag_pattern:      PLAIN_SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:plain_version),
          platforms:        LINUX_AND_APPLE_SILICON,
          asset_proc:       lambda do |tag, platform|
            arch = platform.amd64? ? "x86_64" : "aarch64"
            target = platform.darwin? ? "macos-aarch64" : "linux-#{arch}-musl"
            "rustfs-#{target}-v#{tag}.zip"
          end,
        ),
        FormulaConfig.new(
          name:             "sabiql",
          repo:             "riii111/sabiql",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |_tag, platform|
            os = platform.darwin? ? "apple-darwin" : "unknown-linux-gnu"
            arch = platform.amd64? ? "x86_64" : "aarch64"
            "sabiql-#{arch}-#{os}.tar.gz"
          end,
        ),
        FormulaConfig.new(
          name:             "sql-studio",
          repo:             "frectonz/sql-studio",
          tag_pattern:      PLAIN_SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:plain_version),
          asset_proc:       lambda do |_tag, platform|
            os = platform.darwin? ? "apple-darwin" : "unknown-linux-gnu"
            arch = platform.amd64? ? "x86_64" : "aarch64"
            "sql-studio-#{arch}-#{os}.tar.xz"
          end,
        ),
        FormulaConfig.new(
          name:             "stalwart",
          repo:             "stalwartlabs/stalwart",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |_tag, platform|
            os = platform.darwin? ? "apple-darwin" : "unknown-linux-gnu"
            arch = platform.amd64? ? "x86_64" : "aarch64"
            "stalwart-#{arch}-#{os}.tar.gz"
          end,
        ),
        FormulaConfig.new(
          name:             "tigerbeetle",
          repo:             "tigerbeetle/tigerbeetle",
          tag_pattern:      PLAIN_SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:plain_version),
          asset_proc:       lambda do |_tag, platform|
            if platform.darwin?
              "tigerbeetle-universal-macos.zip"
            else
              arch = platform.amd64? ? "x86_64" : "aarch64"
              "tigerbeetle-#{arch}-linux.zip"
            end
          end,
        ),
        FormulaConfig.new(
          name:             "tigerfs",
          repo:             "timescale/tigerfs",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |_tag, platform|
            arch = platform.amd64? ? "x86_64" : "arm64"
            "tigerfs_#{platform.os.capitalize}_#{arch}.tar.gz"
          end,
        ),
        FormulaConfig.new(
          name:             "vector",
          repo:             "vectordotdev/vector",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          platforms:        LINUX_AND_APPLE_SILICON,
          asset_proc:       lambda do |tag, platform|
            arch = platform.amd64? ? "x86_64" : "aarch64"
            target = platform.darwin? ? "arm64-apple-darwin" : "#{arch}-unknown-linux-musl"
            "vector-#{semver_version(tag)}-#{target}.tar.gz"
          end,
        ),
        FormulaConfig.new(
          name:             "victoria-metrics-cluster",
          repo:             "VictoriaMetrics/VictoriaMetrics",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       victoria_asset("victoria-metrics", suffix: "-cluster"),
        ),
        FormulaConfig.new(
          name:             "victoria-traces",
          repo:             "VictoriaMetrics/VictoriaTraces",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       victoria_asset("victoria-traces"),
        ),
        FormulaConfig.new(
          name:             "vip-manager",
          repo:             "cybertec-postgresql/vip-manager",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          platforms:        LINUX,
          asset_proc:       lambda do |tag, platform|
            arch = platform.amd64? ? "x86_64" : "arm64"
            "vip-manager_#{semver_version(tag)}_Linux_#{arch}.tar.gz"
          end,
        ),
        FormulaConfig.new(
          name:             "vlutils",
          repo:             "VictoriaMetrics/VictoriaLogs",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       victoria_asset("vlutils"),
        ),
        FormulaConfig.new(
          name:             "vmutils",
          repo:             "VictoriaMetrics/VictoriaMetrics",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       victoria_asset("vmutils"),
        ),
        FormulaConfig.new(
          name:             "zfs-exporter",
          repo:             "waitingsong/zfs_exporter",
          tag_pattern:      SEMVER_TAG,
          allow_prerelease: false,
          nounzip:          false,
          explicit_version: false,
          version_proc:     method(:semver_version),
          asset_proc:       lambda do |tag, platform|
            "zfs_exporter-#{semver_version(tag)}.#{platform.os}-#{platform.arch}.tar.gz"
          end,
        ),
      ].freeze
    end
  end

  # Reads release metadata and verified digests from the GitHub API.
  class GitHubClient
    API_ROOT = "https://api.github.com"
    USER_AGENT = "pgsty-infra-updater/1"

    def initialize(token: ENV["GITHUB_TOKEN"] || ENV["GH_TOKEN"] || ENV.fetch("HOMEBREW_GITHUB_API_TOKEN", nil))
      @token = token || authenticated_gh_token
      @releases = {}
    end

    def latest_release(config)
      # Keep packages from the same release (e.g. vmutils and the cluster) in sync.
      key = [config.repo, config.tag_pattern, config.version_proc, config.allow_prerelease]
      @releases[key] ||= select_release(config)
    end

    def select_release(config)
      uri = URI("#{API_ROOT}/repos/#{config.repo}/releases?per_page=100")
      releases = get_json(uri)
      raise Error, "GitHub returned a non-array release list for #{config.repo}" unless releases.is_a?(Array)

      eligible = releases.select do |candidate|
        next false if candidate["draft"]
        next false if candidate["prerelease"] && !config.allow_prerelease

        config.tag_pattern.match?(candidate["tag_name"].to_s)
      end

      # Maintenance branches can publish after a newer minor/major release.
      # GitHub's publication order must not downgrade an installed formula.
      ordered = eligible.sort do |left, right|
        release_version(config, right) <=> release_version(config, left)
      end
      release = ordered.find do |candidate|
        tag = candidate.fetch("tag_name")

        assets = candidate["assets"]
        if assets.is_a?(Array) && assets.empty?
          warn "skipping #{config.repo} #{tag}: release has no binary assets"
          next false
        end

        true
      end
      raise Error, "no eligible release found for #{config.repo}" unless release

      release
    end
    private :select_release

    def sha256(asset, existing_url:, existing_sha:)
      digest = asset["digest"].to_s
      match = /\Asha256:([0-9a-f]{64})\z/.match(digest)
      return match[1] if match

      url = asset.fetch("browser_download_url")
      valid_existing_sha = /\A[0-9a-f]{64}\z/.match?(existing_sha) && existing_sha != "0" * 64
      if url == existing_url && valid_existing_sha
        return existing_sha
      end

      warn "GitHub did not provide a digest for #{asset.fetch("name")}; hashing the asset download"
      digestor = Digest::SHA256.new
      download_sha256(URI(url), digestor: digestor)
    end

    private

    def release_version(config, release)
      tag = release.fetch("tag_name")
      version = if Catalog::TIMESTAMP_TAG.match?(tag)
        tag.scan(/\d/).join
      else
        config.version_for(tag).split("+", 2).first
      end
      Gem::Version.new(version)
    end

    def authenticated_gh_token
      prefix_gh = File.join(ENV.fetch("HOMEBREW_PREFIX", ""), "bin", "gh")
      gh = File.executable?(prefix_gh) ? prefix_gh : "gh"
      stdout, _stderr, status = Open3.capture3(gh, "auth", "token")
      return unless status.success?

      token = stdout.strip
      token unless token.empty?
    rescue Errno::ENOENT
      nil
    end

    def download_sha256(uri, digestor:, redirects: 5)
      trusted_download_uri!(uri)
      raise Error, "too many redirects while downloading #{uri}" if redirects.negative?

      request = Net::HTTP::Get.new(uri)
      request["User-Agent"] = USER_AGENT
      http = Net::HTTP::Proxy(:ENV).new(uri.host, uri.port)
      http.use_ssl = true
      http.open_timeout = 15
      http.read_timeout = 120

      http.request(request) do |response|
        if response.is_a?(Net::HTTPRedirection)
          location = response.fetch("location")
          return download_sha256(URI.join(uri, location), digestor: digestor, redirects: redirects - 1)
        end
        unless response.is_a?(Net::HTTPSuccess)
          raise Error, "release asset download failed for #{uri}: HTTP #{response.code}"
        end

        response.read_body { |chunk| digestor.update(chunk) }
      end
      digestor.hexdigest
    end

    def trusted_download_uri!(uri)
      trusted_host = uri.host == "github.com" || uri.host.to_s.end_with?(".githubusercontent.com")
      return if uri.scheme == "https" && trusted_host

      raise Error, "refusing untrusted release asset URL: #{uri}"
    end

    def get_json(uri)
      request = Net::HTTP::Get.new(uri)
      request["Accept"] = "application/vnd.github+json"
      request["User-Agent"] = USER_AGENT
      request["X-GitHub-Api-Version"] = "2022-11-28"
      request["Authorization"] = "Bearer #{@token}" unless @token.to_s.empty?

      http = Net::HTTP::Proxy(:ENV).new(uri.host, uri.port)
      http.use_ssl = true
      http.open_timeout = 15
      http.read_timeout = 60
      response = http.request(request)
      unless response.is_a?(Net::HTTPSuccess)
        raise Error, "GitHub API request failed for #{uri}: HTTP #{response.code}"
      end

      JSON.parse(response.body)
    end
  end

  # Atomically renders all platform URL/SHA pairs in one Formula.
  class FormulaUpdater
    VERSION_LINE = /^  version "[^"]+"$/

    def initialize(root:, client:)
      @root = root
      @client = client
    end

    def render(config)
      release = @client.latest_release(config)
      tag = release.fetch("tag_name")
      version = config.version_for(tag)
      validate_version!(version)

      path = File.join(@root, "Formula", "#{config.name}.rb")
      source = File.read(path)
      lines = source.lines
      version_indexes = lines.each_index.select { |index| VERSION_LINE.match?(lines[index].chomp) }
      if config.explicit_version || (config.allow_prerelease && /[-+]/.match?(version))
        if version_indexes.empty? && config.allow_prerelease
          homepage_index = lines.index { |line| line.start_with?('  homepage "') }
          raise Error, "#{path} is missing its homepage line" unless homepage_index

          lines.insert(homepage_index + 1, "  version \"#{version}\"\n")
        elsif version_indexes.length == 1
          lines[version_indexes.first] = "  version \"#{version}\"\n"
        else
          raise Error, "#{path} must contain exactly one two-space-indented version line"
        end
      elsif config.allow_prerelease && version_indexes.length == 1
        lines.delete_at(version_indexes.first)
      elsif !version_indexes.empty?
        raise Error, "#{path} must let Homebrew infer its version from the release URL"
      end

      assets = release.fetch("assets").group_by { |asset| asset.fetch("name") }
      config.supported_platforms.each do |platform|
        asset_name = config.asset_name(tag, platform)
        matches = assets.fetch(asset_name, [])
        if matches.length != 1
          raise Error, "#{config.repo} #{tag} must provide exactly one #{asset_name} asset"
        end

        asset = matches.first
        url = asset.fetch("browser_download_url")
        validate_asset_url!(config, url)
        marker_index, url_match, sha_match = platform_block(lines, path, platform)
        sha256 = @client.sha256(asset, existing_url: url_match[2], existing_sha: sha_match[2])
        indent = url_match[1]
        suffix = config.nounzip ? ", using: :nounzip" : ""
        lines[marker_index + 1] = "#{indent}url \"#{url}\"#{suffix}\n"
        lines[marker_index + 2] = "#{indent}sha256 \"#{sha256}\"\n"
      end

      [path, lines.join, tag]
    end

    private

    def validate_version!(version)
      return if /\A[0-9A-Za-z.+TZ-]+\z/.match?(version)

      raise Error, "unsafe formula version: #{version.inspect}"
    end

    def validate_asset_url!(config, url)
      prefix = "https://github.com/#{config.repo}/releases/download/"
      safe_characters = url.index('"').nil? && url.index("\\").nil?
      return if url.start_with?(prefix) && safe_characters

      raise Error, "unexpected release asset URL for #{config.repo}: #{url}"
    end

    def platform_block(lines, path, platform)
      marker = "# update: #{platform.key}"
      indexes = lines.each_index.select { |index| lines[index].strip == marker }
      raise Error, "#{path} must contain exactly one #{marker} marker" if indexes.length != 1

      marker_index = indexes.first
      url_index = marker_index + 1
      sha_index = marker_index + 2
      url_match = /\A(\s*)url "([^"]+)"(?:, using: :nounzip)?\s*\z/.match(lines.fetch(url_index))
      sha_match = /\A(\s*)sha256 "([0-9a-f]{64})"\s*\z/.match(lines.fetch(sha_index))
      return [marker_index, url_match, sha_match] if url_match && sha_match && url_match[1] == sha_match[1]

      raise Error, "#{path} has an invalid URL/SHA block after #{marker}"
    end
  end

  # Parses updater CLI options and defers all writes until every release validates.
  class Runner
    def initialize(argv, root: File.expand_path("..", __dir__))
      @root = root
      @options = { check: false, formulae: [] }
      parse!(argv)
    end

    def run
      configs = Catalog.configs
      unless @options[:formulae].empty?
        unknown = @options[:formulae] - configs.map(&:name)
        raise Error, "unknown formula: #{unknown.join(", ")}" unless unknown.empty?

        configs = configs.select { |config| @options[:formulae].include?(config.name) }
      end

      if @options[:list_supported]
        host = PgstyInfra.host_platform
        configs.each do |config|
          puts config.name if config.supported_platforms.include?(host)
        end
        return 0
      end

      updater = FormulaUpdater.new(root: @root, client: GitHubClient.new)
      rendered = configs.map { |config| updater.render(config) }
      changed = rendered.reject { |path, content, _tag| File.read(path) == content }

      if @options[:check]
        changed.each { |path, _content, tag| warn "outdated: #{File.basename(path)} (latest #{tag})" }
        return changed.empty? ? 0 : 1
      end

      rendered.each do |path, content, tag|
        if File.read(path) == content
          puts "current: #{File.basename(path)} (#{tag})"
        else
          File.write(path, content)
          puts "updated: #{File.basename(path)} (#{tag})"
        end
      end
      0
    end

    private

    def parse!(argv)
      parser = OptionParser.new do |opts|
        opts.banner = "Usage: #{File.basename($PROGRAM_NAME)} [options]"
        opts.on("--check", "Exit non-zero when a formula is not current") { @options[:check] = true }
        opts.on("--list-supported", "List formulae for this host without network access") do
          @options[:list_supported] = true
        end
        opts.on("--formula NAME", "Update/check one formula (repeatable)") do |name|
          @options[:formulae] << name
        end
      end
      parser.parse!(argv)
      raise Error, "unexpected arguments: #{argv.join(" ")}" unless argv.empty?
    rescue OptionParser::ParseError => e
      raise Error, e.message
    end
  end
end

if $PROGRAM_NAME == __FILE__
  begin
    exit PgstyInfra::Runner.new(ARGV).run
  rescue PgstyInfra::Error, JSON::ParserError, KeyError, SystemCallError, Timeout::Error => e
    warn "update-formulae: #{e.message}"
    exit 1
  end
end
