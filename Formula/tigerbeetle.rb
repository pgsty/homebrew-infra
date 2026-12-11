# typed: strict
# frozen_string_literal: true

class Tigerbeetle < Formula
  desc "Financial transactions database"
  homepage "https://tigerbeetle.com"
  license "Apache-2.0"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/tigerbeetle/tigerbeetle/releases/download/0.18.1/tigerbeetle-universal-macos.zip"
      sha256 "eae7af624c44cd6423a140a3959e0ad22a145de845f855a34e6850b31534114f"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/tigerbeetle/tigerbeetle/releases/download/0.18.1/tigerbeetle-universal-macos.zip"
      sha256 "eae7af624c44cd6423a140a3959e0ad22a145de845f855a34e6850b31534114f"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/tigerbeetle/tigerbeetle/releases/download/0.18.1/tigerbeetle-aarch64-linux.zip"
      sha256 "3144d2257a5e7abf4d73c8a16e5c0a5a90e50e3078b7cc7f0ae2c599c8ffa147"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/tigerbeetle/tigerbeetle/releases/download/0.18.1/tigerbeetle-x86_64-linux.zip"
      sha256 "9e8f2cd6e0e4b80a846caf73ec3e881cc3dae92f1196e136caab358124d29a49"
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
