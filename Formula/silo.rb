# typed: strict
# frozen_string_literal: true

class Silo < Formula
  desc "S3-compatible object storage server maintained by PGSTY"
  homepage "https://silo.pgsty.com"
  version "2026-12-07T07-00-00Z"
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
      url "https://github.com/pgsty/silo/releases/download/RELEASE.2026-12-07T07-00-00Z/silo_20261207070000.0.0_darwin_arm64.tar.gz"
      sha256 "2c6ed8bf65fa342ee2bb839fc96a39bbc511c708958f70bc1bdde6d28001e5d6"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/silo/releases/download/RELEASE.2026-12-07T07-00-00Z/silo_20261207070000.0.0_darwin_amd64.tar.gz"
      sha256 "f01f56e7101556ec7dcbc13c3e51006b2eabec1951113589e648b93e68a9b590"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/silo/releases/download/RELEASE.2026-12-07T07-00-00Z/silo_20261207070000.0.0_linux_arm64.tar.gz"
      sha256 "106732f4e7b746cbb44ed7f28218e36b7dc25b3c80cf1062a9a66b557163b9da"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/silo/releases/download/RELEASE.2026-12-07T07-00-00Z/silo_20261207070000.0.0_linux_amd64.tar.gz"
      sha256 "8667a204e198a8f5fa08d1a006dd5016ae7a44e48307c50eb4dcb56153e5e9ed"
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
