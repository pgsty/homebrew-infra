# typed: strict
# frozen_string_literal: true

class Agentsview < Formula
  desc "Browse, search, and track costs across AI coding agents"
  homepage "https://github.com/kenn-io/agentsview"
  license "MIT"

  on_macos do
    depends_on macos: :tahoe

    on_arm do
      # update: darwin_arm64
      url "https://github.com/kenn-io/agentsview/releases/download/v0.53.0/agentsview_0.53.0_darwin_arm64.tar.gz"
      sha256 "26973f81c469094c9e9f3a436053c78751192c098e30b7523da0436f008b9d06"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/kenn-io/agentsview/releases/download/v0.53.0/agentsview_0.53.0_darwin_amd64.tar.gz"
      sha256 "9e1b247b90a6dca0e08b632f3d7e9555edf172cc1c4980f2377e3e901fa95500"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/kenn-io/agentsview/releases/download/v0.53.0/agentsview_0.53.0_linux_arm64.tar.gz"
      sha256 "4721c9592771db7bd7a62ff34a1495470c122c5ac45ccf2ed6164fe737921f41"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/kenn-io/agentsview/releases/download/v0.53.0/agentsview_0.53.0_linux_amd64.tar.gz"
      sha256 "875b6d56302733ed0360ab4a1bf08f61bd3133423f61fd713331d77e977bffc6"
    end
  end

  def install
    bin.install "agentsview"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentsview --version 2>&1")
  end
end
