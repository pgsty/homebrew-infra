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
      url "https://github.com/kenn-io/agentsview/releases/download/v0.49.1/agentsview_0.49.1_darwin_arm64.tar.gz"
      sha256 "513c69e3b72d7826853f9132b932f993907a11d01399d46a27d63c5b8d6fcff0"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/kenn-io/agentsview/releases/download/v0.49.1/agentsview_0.49.1_darwin_amd64.tar.gz"
      sha256 "c9f04d1c5537918639dda8d6fb25337dcffceb9bfadc638ee172474e650dd5c2"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/kenn-io/agentsview/releases/download/v0.49.1/agentsview_0.49.1_linux_arm64.tar.gz"
      sha256 "7ab6b377057bee5566c441e6cc0962825cd8bca59b17aef1a5b1830fb2fc2ebd"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/kenn-io/agentsview/releases/download/v0.49.1/agentsview_0.49.1_linux_amd64.tar.gz"
      sha256 "600e55c450292969b0e6e6cf8b45adcbda6621eae19b46229ceb8f96184b1b29"
    end
  end

  def install
    bin.install "agentsview"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentsview --version 2>&1")
  end
end
