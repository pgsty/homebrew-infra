# typed: strict
# frozen_string_literal: true

class Stalwart < Formula
  desc "Secure and scalable mail and collaboration server"
  homepage "https://stalw.art"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.4.0/stalwart-aarch64-apple-darwin.tar.gz"
      sha256 "e2a4cbb8a80f2756c48accfb1c0f8b6f5ddd1136c78d8796dd236e47e9353002"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.4.0/stalwart-x86_64-apple-darwin.tar.gz"
      sha256 "1894743d27830d77b975d81406f0ad03052644b69d9909dc51840e8617bfd3de"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.4.0/stalwart-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d8d558b280e809d80ceffa411dd0fa5317c6b26da389fdd42c9f82202b1b7ceb"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.4.0/stalwart-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e58c4731a9825bb2e0d0a63108c055cc809d8130558592602ff8068750027f52"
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
