# typed: strict
# frozen_string_literal: true

class Headscale < Formula
  desc "Open source implementation of the Tailscale control server"
  homepage "https://headscale.net"
  license "BSD-3-Clause"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      # update: darwin_arm64
      url "https://github.com/juanfont/headscale/releases/download/v0.29.9/headscale_0.29.9_darwin_arm64", using: :nounzip
      sha256 "cccc19dbfc704f150ba8be5ee5195091ea2f45a98588e3e7923c698d5bce10e9"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/juanfont/headscale/releases/download/v0.29.9/headscale_0.29.9_darwin_amd64", using: :nounzip
      sha256 "c2c87f4b45c93652f600a7e7d25d453fa181810d4acd07c9218290dc08eacdb2"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/juanfont/headscale/releases/download/v0.29.9/headscale_0.29.9_linux_arm64", using: :nounzip
      sha256 "06a6bd3a64847786bac16c1ee27a9fbd77e9bdeae2341c53b076e32acf30cea9"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/juanfont/headscale/releases/download/v0.29.9/headscale_0.29.9_linux_amd64", using: :nounzip
      sha256 "b40becb5d94675a05fa7ec11a5ccd0c5c92ecaf03aee80afd3b0c05ef1cfe746"
    end
  end

  def install
    platform = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "headscale_#{version}_#{platform}_#{arch}" => "headscale"
    chmod 0755, bin/"headscale"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/headscale version 2>&1")
  end
end
