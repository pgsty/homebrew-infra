# typed: strict
# frozen_string_literal: true

class Tigerbeetle < Formula
  desc "Financial transactions database"
  homepage "https://tigerbeetle.com"
  license "Apache-2.0"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/tigerbeetle/tigerbeetle/releases/download/0.18.2/tigerbeetle-universal-macos.zip"
      sha256 "88daa7b1f953ac59d2863b954d0adb508fd4d8e5ad8e42391be5366d2828ca11"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/tigerbeetle/tigerbeetle/releases/download/0.18.2/tigerbeetle-universal-macos.zip"
      sha256 "88daa7b1f953ac59d2863b954d0adb508fd4d8e5ad8e42391be5366d2828ca11"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/tigerbeetle/tigerbeetle/releases/download/0.18.2/tigerbeetle-aarch64-linux.zip"
      sha256 "a0a67954d081ae1119a0784cd82e25682a6d85acfe9d5eafe96b547a6f88fe59"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/tigerbeetle/tigerbeetle/releases/download/0.18.2/tigerbeetle-x86_64-linux.zip"
      sha256 "96b2ae5a306d6df8972b8c28b701d5384573c049c30d2e6d77641b8e33634aca"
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
