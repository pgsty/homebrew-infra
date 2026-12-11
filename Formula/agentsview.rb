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
      url "https://github.com/kenn-io/agentsview/releases/download/v0.51.0/agentsview_0.51.0_darwin_arm64.tar.gz"
      sha256 "ec09ad5edec11f0c691b17ad87c607cf0ba37100340141d7e7710381af367020"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/kenn-io/agentsview/releases/download/v0.51.0/agentsview_0.51.0_darwin_amd64.tar.gz"
      sha256 "f8bb0f3e7358c23e7381c4e40d3b7b4d0431519443dc42967875a0e7095ade60"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/kenn-io/agentsview/releases/download/v0.51.0/agentsview_0.51.0_linux_arm64.tar.gz"
      sha256 "51986982082b1258f4f309ac4857910bec169033783e336bc43f943e982d1818"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/kenn-io/agentsview/releases/download/v0.51.0/agentsview_0.51.0_linux_amd64.tar.gz"
      sha256 "da370af547cf244d7365ffb59625f9d28a0c7b85ba66b3fc58fae5f7c409283a"
    end
  end

  def install
    bin.install "agentsview"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentsview --version 2>&1")
  end
end
