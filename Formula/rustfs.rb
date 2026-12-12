# typed: strict
# frozen_string_literal: true

class Rustfs < Formula
  desc "Distributed S3-compatible object storage server"
  homepage "https://rustfs.com"
  # update: darwin_arm64
  url "https://github.com/rustfs/rustfs/releases/download/1.0.7/rustfs-macos-aarch64-v1.0.7.zip"
  sha256 "4b8c7cf06c9b1c640bf48efdb92f0ab6857cac2836f591f3642c81d2d2f0813f"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/rustfs/rustfs/releases/download/1.0.7/rustfs-linux-aarch64-musl-v1.0.7.zip"
      sha256 "e2c6d45105dd05df2f35547fbebfacf40dfba6ec4f8c31b86e30934faea79e76"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/rustfs/rustfs/releases/download/1.0.7/rustfs-linux-x86_64-musl-v1.0.7.zip"
      sha256 "c90a40ba8cdc1468c71029a4d65fdd13449720183d3a8e00bc61ab09fcd448a5"
    end
  end

  def install
    bin.install "rustfs"
  end

  test do
    assert_match "rustfs #{version}", shell_output("#{bin}/rustfs --version 2>&1")
    assert_match "--address", shell_output("#{bin}/rustfs server --help 2>&1")
  end
end
