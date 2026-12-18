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
      url "https://github.com/kenn-io/agentsview/releases/download/v0.52.0/agentsview_0.52.0_darwin_arm64.tar.gz"
      sha256 "f4af99e22b956e5450675c1b9ff37b196218f838d283a186cd0852c891827be0"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/kenn-io/agentsview/releases/download/v0.52.0/agentsview_0.52.0_darwin_amd64.tar.gz"
      sha256 "8746c96fa68d664f70fc44a6ba6c2f3976f1657795924fbc81eef10ddc7a45d0"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/kenn-io/agentsview/releases/download/v0.52.0/agentsview_0.52.0_linux_arm64.tar.gz"
      sha256 "215795f34084ec63c41e08c45a23310608be72bf710757d75a14187f17fdf741"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/kenn-io/agentsview/releases/download/v0.52.0/agentsview_0.52.0_linux_amd64.tar.gz"
      sha256 "2435b7ef4029297aeeee9dd3c36cfd9a0b77f83562d8fe763849d97c18c38489"
    end
  end

  def install
    bin.install "agentsview"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentsview --version 2>&1")
  end
end
