# typed: strict
# frozen_string_literal: true

class Kes < Formula
  desc "Key encryption service for Silo and S3-compatible storage"
  homepage "https://github.com/pgsty/kes"
  version "2026-12-16T00-00-00Z"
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
      url "https://github.com/pgsty/kes/releases/download/RELEASE.2026-12-16T00-00-00Z/kes_20261216000000.0.0_darwin_arm64.tar.gz"
      sha256 "c438128974e1769ee01f9445bfa519374ec0c3de3b3e05e2d2182ac2e51a1607"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/kes/releases/download/RELEASE.2026-12-16T00-00-00Z/kes_20261216000000.0.0_darwin_amd64.tar.gz"
      sha256 "24a31e6eb65442b381a0900ee9505e0810d0f9589990a5dd5e9a6b57c76bb92a"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/kes/releases/download/RELEASE.2026-12-16T00-00-00Z/kes_20261216000000.0.0_linux_arm64.tar.gz"
      sha256 "fbca36ecec15c4a8581dadf6d105aac1058791c83eea6aec790db3ab1e011167"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/kes/releases/download/RELEASE.2026-12-16T00-00-00Z/kes_20261216000000.0.0_linux_amd64.tar.gz"
      sha256 "7dfabff7d53faeef15d923291afc60805167134fc853a0138e7b64368db2260d"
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
