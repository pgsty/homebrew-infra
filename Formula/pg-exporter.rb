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
      url "https://github.com/pgsty/pg_exporter/releases/download/v1.8.0/pg_exporter-1.8.0.darwin-arm64.tar.gz"
      sha256 "df90d918ac5aaddc60475e0e59e3afff982003078a5a7a17600236c33264957d"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/pg_exporter/releases/download/v1.8.0/pg_exporter-1.8.0.darwin-amd64.tar.gz"
      sha256 "dfb3f96fd1cfd9c33fd502d2c909a23b1cba6fd32de3a274ee0584489bb989f4"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/pg_exporter/releases/download/v1.8.0/pg_exporter-1.8.0.linux-arm64.tar.gz"
      sha256 "8a83157a3642a8e01dd2615c06a5a1da06f37dbe539ff5bc94ff1a0ab4ad126d"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/pg_exporter/releases/download/v1.8.0/pg_exporter-1.8.0.linux-amd64.tar.gz"
      sha256 "d8b230892e5a49181296670672ce4117801cfb79f8394978e61d4538ab220804"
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
