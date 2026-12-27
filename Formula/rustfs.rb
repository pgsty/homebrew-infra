# typed: strict
# frozen_string_literal: true

class Rustfs < Formula
  desc "Distributed S3-compatible object storage server"
  homepage "https://rustfs.com"
  # update: darwin_arm64
  url "https://github.com/rustfs/rustfs/releases/download/1.1.0/rustfs-macos-aarch64-v1.1.0.zip"
  sha256 "952482d9a68feab924efd9e42ca6c7eecca3235c53f424a1b97a12c63662efb4"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/rustfs/rustfs/releases/download/1.1.0/rustfs-linux-aarch64-musl-v1.1.0.zip"
      sha256 "5677ac0ffcfbdf25a43242194afbe9d0f5f36a3f9d834deb75f3571b60cde1c5"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/rustfs/rustfs/releases/download/1.1.0/rustfs-linux-x86_64-musl-v1.1.0.zip"
      sha256 "13774255d281bd54e0b8d44c63dc9e6923b64fe347eedfd23a2177733a108018"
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
