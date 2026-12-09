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
      url "https://github.com/pgsty/pg_exporter/releases/download/v1.7.2/pg_exporter-1.7.2.darwin-arm64.tar.gz"
      sha256 "23000c407c8ae4ac3f8736bc5d28ea97515871d687d4f4208ef00fc91b5c4776"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/pg_exporter/releases/download/v1.7.2/pg_exporter-1.7.2.darwin-amd64.tar.gz"
      sha256 "235e52d85f10c112a8611071cb2a54ca4720314ed154d12f117111ebde52b83b"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/pg_exporter/releases/download/v1.7.2/pg_exporter-1.7.2.linux-arm64.tar.gz"
      sha256 "793a3f77d91e10b412190d0ecc2c6fe8a292fe0186b2668bd8d2eb2312292e51"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/pg_exporter/releases/download/v1.7.2/pg_exporter-1.7.2.linux-amd64.tar.gz"
      sha256 "1629cd1d8e6a5e874cbbfa955f293bf177e0cef705db30f0997ac51c0226f05b"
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
