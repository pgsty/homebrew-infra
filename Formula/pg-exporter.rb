# typed: strict
# frozen_string_literal: true

class PgExporter < Formula
  desc "Advanced PostgreSQL and PgBouncer metrics exporter for Prometheus"
  homepage "https://pigsty.io/docs/pg_exporter"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      # update: darwin_arm64
      url "https://github.com/pgsty/pg_exporter/releases/download/v1.7.0/pg_exporter-1.7.0.darwin-arm64.tar.gz"
      sha256 "6a1c26ea94ee39928b64fd329b39667e64a5edaa354bba5aa72f878362122223"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/pg_exporter/releases/download/v1.7.0/pg_exporter-1.7.0.darwin-amd64.tar.gz"
      sha256 "b1d6554786390e42408f0ee838c50aaf1f122c5160d39ba34fc2850573407bf5"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/pg_exporter/releases/download/v1.7.0/pg_exporter-1.7.0.linux-arm64.tar.gz"
      sha256 "57b62612cb75340b6a2ba2790ae50682b63635494129858724631588eff5975d"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/pg_exporter/releases/download/v1.7.0/pg_exporter-1.7.0.linux-amd64.tar.gz"
      sha256 "0d87c0a739e3ea820276568b678672ebf81c9ed34bec5044d1ba20ea5d0860ff"
    end
  end

  def install
    bin.install "pg_exporter"
    etc.install "pg_exporter.yml"
  end

  def caveats
    <<~EOS
      Configure the PostgreSQL target before starting pg_exporter:
        export PG_EXPORTER_URL='postgres://user:pass@127.0.0.1:5432/postgres?sslmode=disable'
        pg_exporter --config #{etc}/pg_exporter.yml

      The installed collector configuration is:
        #{etc}/pg_exporter.yml

      When upgrading, merge the new collector configuration as well as updating
      the binary. Homebrew preserves an existing configuration and writes the
      new default to #{etc}/pg_exporter.yml.default.
    EOS
  end

  test do
    assert_match "pg_exporter v#{version}", shell_output("#{bin}/pg_exporter --version 2>&1")
    assert_match "postgres target url", shell_output("#{bin}/pg_exporter --help 2>&1")
  end
end
