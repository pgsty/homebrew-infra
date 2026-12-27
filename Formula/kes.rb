# typed: strict
# frozen_string_literal: true

class Kes < Formula
  desc "Key encryption service for Silo and S3-compatible storage"
  homepage "https://github.com/pgsty/kes"
  version "2026-12-26T00-00-00Z"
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
      url "https://github.com/pgsty/kes/releases/download/RELEASE.2026-12-26T00-00-00Z/kes_20261226000000.0.0_darwin_arm64.tar.gz"
      sha256 "b4dd2445de47c19ee58acba80b8ebd39e92c85579d61499d5f28a46edf546d7e"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/kes/releases/download/RELEASE.2026-12-26T00-00-00Z/kes_20261226000000.0.0_darwin_amd64.tar.gz"
      sha256 "0f1eb7ce90d97bbfb69e89ce8ba5e66f4ecf3a7dbecc2d8841c62e9593a3bac5"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/kes/releases/download/RELEASE.2026-12-26T00-00-00Z/kes_20261226000000.0.0_linux_arm64.tar.gz"
      sha256 "7e7f616163de4ba3959293bbae04a3a1b7faa1f30a55bbe06ea5a77e3c9e7a47"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/kes/releases/download/RELEASE.2026-12-26T00-00-00Z/kes_20261226000000.0.0_linux_amd64.tar.gz"
      sha256 "5e3fcad794a2d203498181fc03cb0cb437e97b2c71d575629ac429734933dda4"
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
