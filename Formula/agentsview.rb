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
      url "https://github.com/kenn-io/agentsview/releases/download/v0.50.0/agentsview_0.50.0_darwin_arm64.tar.gz"
      sha256 "c890eb246c91b57f44116ba1b46880f75c572ad6384ca56070f7de807d6ce268"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/kenn-io/agentsview/releases/download/v0.50.0/agentsview_0.50.0_darwin_amd64.tar.gz"
      sha256 "b11fedf7617a115c71d0d1b158a4ae897874326b9f9e2829624fd848155bf098"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/kenn-io/agentsview/releases/download/v0.50.0/agentsview_0.50.0_linux_arm64.tar.gz"
      sha256 "8b90ac683e46ce6189dffccb53736d473e3d3f3b21365307de056fb95cd40d64"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/kenn-io/agentsview/releases/download/v0.50.0/agentsview_0.50.0_linux_amd64.tar.gz"
      sha256 "4e2268b2b28bb4932f1e84b5e8bebe002da69e1d830d8835ef343c40070b32b6"
    end
  end

  def install
    bin.install "agentsview"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentsview --version 2>&1")
  end
end
