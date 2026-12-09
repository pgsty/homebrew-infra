# typed: strict
# frozen_string_literal: true

class Stalwart < Formula
  desc "Secure and scalable mail and collaboration server"
  homepage "https://stalw.art"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.2.4/stalwart-aarch64-apple-darwin.tar.gz"
      sha256 "a310e5bd4697f821da641eae8b0fb8dfdf164be3891fa298343f91e4997c11cc"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.2.4/stalwart-x86_64-apple-darwin.tar.gz"
      sha256 "d0dac558be5dbe7aede5a4eb74ddddcd0f72cf127ef34037ccd54d180d2f5581"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.2.4/stalwart-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bb185799bd07d8c0b5f70b9505872f1916b8e10b805a794733e129e9cf9b8ed4"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.2.4/stalwart-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4e81b666be57e99945b151de8dfca69c491e0feba64b8af98485a520acc5dc7d"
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
