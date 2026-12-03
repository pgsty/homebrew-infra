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
      url "https://github.com/juanfont/headscale/releases/download/v0.29.8/headscale_0.29.8_darwin_arm64", using: :nounzip
      sha256 "7348ad39eabc943dad14b78d268bd43c2189aae34756ee60e5f09ce36b54c4d3"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/juanfont/headscale/releases/download/v0.29.8/headscale_0.29.8_darwin_amd64", using: :nounzip
      sha256 "0f169588fa533d5780d0bc13aca3b47c2a949c260e489db899679217bf793a47"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/juanfont/headscale/releases/download/v0.29.8/headscale_0.29.8_linux_arm64", using: :nounzip
      sha256 "0b02e6f23e0fc3cbe679f9fd3abf9933f6c579e1cb7fca94e2d921d15948b755"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/juanfont/headscale/releases/download/v0.29.8/headscale_0.29.8_linux_amd64", using: :nounzip
      sha256 "4f55dc066924bdc234a4b300c7330df4fbd89d42ba180176b6335d4a3c19759b"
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
