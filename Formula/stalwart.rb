# typed: strict
# frozen_string_literal: true

class Stalwart < Formula
  desc "Secure and scalable mail and collaboration server"
  homepage "https://stalw.art"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.3.1/stalwart-aarch64-apple-darwin.tar.gz"
      sha256 "0550e67927f26954cb44934c402a73ed2de0ebaac8b1cfce80bd64ef19ced249"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.3.1/stalwart-x86_64-apple-darwin.tar.gz"
      sha256 "44293b4fcbf82c45be8dbd0364332e28b1c15152f6e910d677ae65b6bdc7ced0"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.3.1/stalwart-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8a99f0144a381580b3e613147dbf935d6f094aed515b4a6eff66c49d5c22f677"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.3.1/stalwart-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9a6cfd249d047ba7e0a13c9b12590beac29a44d1ae286aaf9e08ac8d4df69bb7"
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
