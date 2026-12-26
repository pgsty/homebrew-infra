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
      url "https://github.com/pgsty/silo-console/releases/download/v2.8.8/silo-console-darwin-arm64", using: :nounzip
      sha256 "57fdcb8f6c9693a2e8e07eac12e1c173048061673c0381d97a88cd450f30c8a0"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/silo-console/releases/download/v2.8.8/silo-console-darwin-amd64", using: :nounzip
      sha256 "548e27433b2eae4db8099a35992f1bfeec87c7713ad5a12e1880c1fdb69f7013"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/silo-console/releases/download/v2.8.8/silo-console-linux-arm64", using: :nounzip
      sha256 "76005ad68d47d2de8c7ad1874e05b1152e79e0191c04d31eba364a4601eb0415"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/silo-console/releases/download/v2.8.8/silo-console-linux-amd64", using: :nounzip
      sha256 "ca6159e5868cc5f55e5cfde311810d49d80770450b0fb8b485e6aa392773aa9a"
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
