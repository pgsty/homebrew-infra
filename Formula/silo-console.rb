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
      url "https://github.com/pgsty/silo-console/releases/download/v2.8.5/silo-console-darwin-arm64", using: :nounzip
      sha256 "2a2236faa0b8aff767738422386f5cb27457a460d52939916e897906900584e2"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/silo-console/releases/download/v2.8.5/silo-console-darwin-amd64", using: :nounzip
      sha256 "862c46f0ce0ac3fbf1bbe5a2cd71cdd97bd430d0005b5e32ee8ca6cb08d6ab2f"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/silo-console/releases/download/v2.8.5/silo-console-linux-arm64", using: :nounzip
      sha256 "a7430d2eed2b3c64b6aa62aafb63f7f9270fce9355fdf841535fea3a59e9f82a"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/silo-console/releases/download/v2.8.5/silo-console-linux-amd64", using: :nounzip
      sha256 "64e21321b5ce9131dd6d46c337bceb198412b1332173d4dcf6c8431bc42cd863"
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
