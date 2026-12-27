# typed: strict
# frozen_string_literal: true

class Stalwart < Formula
  desc "Secure and scalable mail and collaboration server"
  homepage "https://stalw.art"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.3.2/stalwart-aarch64-apple-darwin.tar.gz"
      sha256 "1277ffd56ecaca0fa1a5cb4848f4688d8fa66902c22b6655b09a11652667a854"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.3.2/stalwart-x86_64-apple-darwin.tar.gz"
      sha256 "442bcebd684ab6913c4fa8e768cfcdb6cf0dc884074c7f206a3f6c43ca957308"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.3.2/stalwart-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b5d5b44c1280932595ca14d01ce7114dff4c6c5a51c52fc487ef7a63cbf916f9"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.3.2/stalwart-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "93f67daa04f446db3ed077549e116f0aa8cd25e23fc8d26616fcfcdc5c56aa45"
    end
  end

  def install
    bin.install "stalwart"
    chmod 0755, bin/"stalwart"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stalwart --version 2>&1")
  end
end
