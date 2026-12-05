# typed: strict
# frozen_string_literal: true

class Stalwart < Formula
  desc "Secure and scalable mail and collaboration server"
  homepage "https://stalw.art"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.2.3/stalwart-aarch64-apple-darwin.tar.gz"
      sha256 "95ca275c57700c796e2b30d015465e6057df4918c292b835650ee5810bc82cea"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.2.3/stalwart-x86_64-apple-darwin.tar.gz"
      sha256 "730c81413ff6e9662f3f7423773f07577e5c6b1eb3d1c4de7bdf31881ac61f29"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.2.3/stalwart-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "139ed411b55fc66f811ca58833f299ce7682914a8bca869e17570564be3ea5bb"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/stalwartlabs/stalwart/releases/download/v1.2.3/stalwart-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "273cc4f2f2ae7aa9a72ae50eddc6a6159148e45e17fc41a3546244fbc4588aff"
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
