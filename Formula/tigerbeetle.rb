# typed: strict
# frozen_string_literal: true

class Tigerbeetle < Formula
  desc "Financial transactions database"
  homepage "https://tigerbeetle.com"
  license "Apache-2.0"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/tigerbeetle/tigerbeetle/releases/download/0.18.0/tigerbeetle-universal-macos.zip"
      sha256 "004bc35ab0eeb9543810f527cd92ff523a3569c0b5c9efc076c8bf7526e68235"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/tigerbeetle/tigerbeetle/releases/download/0.18.0/tigerbeetle-universal-macos.zip"
      sha256 "004bc35ab0eeb9543810f527cd92ff523a3569c0b5c9efc076c8bf7526e68235"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/tigerbeetle/tigerbeetle/releases/download/0.18.0/tigerbeetle-aarch64-linux.zip"
      sha256 "649100f819367e512b75e995ee7bd3043323b467ddf3f890b6a1964de28d01a9"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/tigerbeetle/tigerbeetle/releases/download/0.18.0/tigerbeetle-x86_64-linux.zip"
      sha256 "cef82bad3ddedaddb69f9f09f6fdde317c81702a8d4d40647557982bf37577bd"
    end
  end

  # Homebrew's Mach-O parser does not recognize the upstream universal binary.
  skip_clean "bin/tigerbeetle"

  def install
    bin.install "tigerbeetle"
    chmod 0755, bin/"tigerbeetle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tigerbeetle version")
    assert_match "process.release=", shell_output("#{bin}/tigerbeetle version --verbose")
  end
end
