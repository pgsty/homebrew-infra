# typed: strict
# frozen_string_literal: true

class SiloConsole < Formula
  desc "Administrative web console for Silo and MinIO servers"
  homepage "https://silo.pgsty.com"
  license "AGPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      # update: darwin_arm64
      url "https://github.com/pgsty/silo-console/releases/download/v2.8.2/silo-console-darwin-arm64", using: :nounzip
      sha256 "75eaaed843dfd2ddf0c3d93625cee8970b11c26c52e1834bd8aaef87b7be8452"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/silo-console/releases/download/v2.8.2/silo-console-darwin-amd64", using: :nounzip
      sha256 "3d79e21f3cff3b2dc016353c9b42c3bff271066dad8d5188ae7605c04e65b67d"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/silo-console/releases/download/v2.8.2/silo-console-linux-arm64", using: :nounzip
      sha256 "569860258469a59180d0b740a719c9e4d36c4868e02fd35c5c30f39ecd83e92f"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/silo-console/releases/download/v2.8.2/silo-console-linux-amd64", using: :nounzip
      sha256 "a8e04c4cf350c59b63cbe716cbd1fb6655e7c6819c22df94233a83e8919b9b9b"
    end
  end

  def install
    platform = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "silo-console-#{platform}-#{arch}" => "silo-console"
    chmod 0755, bin/"silo-console"
  end

  def caveats
    <<~EOS
      Start the console after configuring its target Silo/MinIO server:
        silo-console server --port 9001

      See https://silo.pgsty.com for the supported environment variables and
      production deployment guidance.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/silo-console --version 2>&1")
    assert_match "server", shell_output("#{bin}/silo-console server --help 2>&1")
  end
end
