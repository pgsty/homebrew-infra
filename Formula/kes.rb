# typed: strict
# frozen_string_literal: true

class Kes < Formula
  desc "Key encryption service for Silo and S3-compatible storage"
  homepage "https://github.com/pgsty/kes"
  version "2026-12-07T07-00-00Z"
  license "AGPL-3.0-only"

  livecheck do
    url :stable
    regex(/^(?:RELEASE[._-]?)?([\dTZ-]+)$/i)
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      # update: darwin_arm64
      url "https://github.com/pgsty/kes/releases/download/RELEASE.2026-12-07T07-00-00Z/kes_20261207070000.0.0_darwin_arm64.tar.gz"
      sha256 "4927ab4a32b797f818f1e24c8047b313dcf0be4e840cb2ae9064b7bcb425a4d2"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/kes/releases/download/RELEASE.2026-12-07T07-00-00Z/kes_20261207070000.0.0_darwin_amd64.tar.gz"
      sha256 "c88c8e2a516d537df639df72e0d3dd4db9c21e48ecbf64217c06e18dc04dcd29"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/kes/releases/download/RELEASE.2026-12-07T07-00-00Z/kes_20261207070000.0.0_linux_arm64.tar.gz"
      sha256 "9e3f38644bbcb6d81dbdbd52f53180e578887e77bb701db125d64e1971a8e06e"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/kes/releases/download/RELEASE.2026-12-07T07-00-00Z/kes_20261207070000.0.0_linux_amd64.tar.gz"
      sha256 "c7a939cccdda81d6618f950da62a843d54b4a5dec6248fe8a27c7bd273b77806"
    end
  end

  def install
    bin.install "kes"
    doc.install "README.md", "README_ZH.md", "NOTICE", "CREDITS"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kes --version 2>&1")
    system bin/"kes", "identity", "new", "--key", "client.key", "--cert", "client.crt", "localhost"
    assert_match "PRIVATE KEY", (testpath/"client.key").read
    assert_match "CERTIFICATE", (testpath/"client.crt").read
  end
end
