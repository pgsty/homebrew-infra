# typed: strict
# frozen_string_literal: true

class LokiCanary < Formula
  desc "Synthetic log writer and reader for validating Loki availability"
  homepage "https://grafana.com/docs/loki/latest/operations/loki-canary/"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/grafana/loki/releases/download/v3.7.11/loki-canary-darwin-arm64.zip"
      sha256 "e547417cb4622927cb48d4a17859a75a51519fb8a96862499aa05567639afafc"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/grafana/loki/releases/download/v3.7.11/loki-canary-darwin-amd64.zip"
      sha256 "cac321422d442458cffd1a7f7ce844bd8a8bf04184da5ece9ca21fc4f056487c"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/grafana/loki/releases/download/v3.7.11/loki-canary-linux-arm64.zip"
      sha256 "80e198c9bd293536d9856250999235aadc60607a5f3d26b1674e0bdb8f2a2b8a"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/grafana/loki/releases/download/v3.7.11/loki-canary-linux-amd64.zip"
      sha256 "a63251a407ffe9b3b6ff2b9c172823a9d582e8160992693400017731a60b46b9"
    end
  end

  def install
    platform = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "loki-canary-#{platform}-#{arch}" => "loki-canary"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loki-canary --version 2>&1")
  end
end
