# typed: strict
# frozen_string_literal: true

class Silo < Formula
  desc "S3-compatible object storage server maintained by PGSTY"
  homepage "https://silo.pgsty.com"
  version "2027-01-01T00-00-00Z"
  license "AGPL-3.0-or-later"

  livecheck do
    url :stable
    regex(/^(?:RELEASE[._-]?)?([\dTZ-]+)$/i)
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      # update: darwin_arm64
      url "https://github.com/pgsty/silo/releases/download/RELEASE.2027-01-01T00-00-00Z/silo_20270101000000.0.0_darwin_arm64.tar.gz"
      sha256 "f5b25d56859474d88342122be07859eefceac07e6bb9d15287f5ae0923b2c72f"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/silo/releases/download/RELEASE.2027-01-01T00-00-00Z/silo_20270101000000.0.0_darwin_amd64.tar.gz"
      sha256 "527c9bb11d5fdb08fb86d16a7bd1b3ffff410f73d4781305a25cffef8307872b"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/silo/releases/download/RELEASE.2027-01-01T00-00-00Z/silo_20270101000000.0.0_linux_arm64.tar.gz"
      sha256 "fc57f326d13fdf63fceac0cf1e9e1f5e0f568c9a56fb587960333a2c2729cddf"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/silo/releases/download/RELEASE.2027-01-01T00-00-00Z/silo_20270101000000.0.0_linux_amd64.tar.gz"
      sha256 "fdd71e6883c02934f6e1a7dd5d260af4b4824d8f34a84e11fb0a466decdf257f"
    end
  end

  def install
    bin.install "silo"
    doc.install "README.md", "NOTICE"
  end

  post_install_steps do
    mkdir_p "silo", base: :var
    mkdir_p "silo/certs", base: :etc
  end

  service do
    run [opt_bin/"silo", "server", "--certs-dir=#{etc}/silo/certs", "--address=:9000", var/"silo"]
    keep_alive true
    working_dir HOMEBREW_PREFIX
    log_path var/"log/silo.log"
    error_log_path var/"log/silo.log"
  end

  def caveats
    <<~EOS
      Silo stores data in:
        #{var}/silo

      Configure production credentials before starting the service. Silo keeps
      MinIO-compatible MINIO_ROOT_USER and MINIO_ROOT_PASSWORD environment names.

      Start an interactive server with:
        silo server #{var}/silo

      Or manage the default service with:
        brew services start silo
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/silo --version 2>&1")
    assert_match "server", shell_output("#{bin}/silo server --help 2>&1")
  end
end
