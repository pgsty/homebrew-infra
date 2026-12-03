# typed: strict
# frozen_string_literal: true

class Stalwart < Formula
  desc "Secure and scalable mail and collaboration server"
  homepage "https://stalw.art"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.2.2/stalwart-aarch64-apple-darwin.tar.gz"
      sha256 "322936b9bf923253f6fecd8e2d071aa4d6a268a5e809a92dd9d9d973c73473f3"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.2.2/stalwart-x86_64-apple-darwin.tar.gz"
      sha256 "60378d7a5cf7afbea7e60f0aca866c114e6e6be35d2a6f02bf9511d9eaf7201a"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.2.2/stalwart-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "df635aece4c10c45a9b62a7d0b2fdcd7e4ab258191db2681d723634ee97ef37f"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.2.2/stalwart-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2c1afc7aaf809ec940e7f6edfa17d2193ad6893efd91a76e3d5d923b366583d2"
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
