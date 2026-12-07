# typed: strict
# frozen_string_literal: true

class Pig < Formula
  desc "PostgreSQL extension package manager and administration CLI"
  homepage "https://pig.pgsty.com"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      # update: darwin_arm64
      url "https://github.com/pgsty/pig/releases/download/v1.12.0/pig-v1.12.0.darwin-arm64.tar.gz"
      sha256 "c48c2b81dac73875a85f7ed1ff35ad59a687df0f98a5b067da8dc9361d8590f3"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/pig/releases/download/v1.12.0/pig-v1.12.0.darwin-amd64.tar.gz"
      sha256 "ce209070d2ec482b2a05c4db3d927f34d0b34ccad2e29066bc9bf1b6a25dcdb3"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/pig/releases/download/v1.12.0/pig-v1.12.0.linux-arm64.tar.gz"
      sha256 "636d8f3743896f16e483131d5563c46e610aeebe710a4e9e1867704bab1fe463"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/pig/releases/download/v1.12.0/pig-v1.12.0.linux-amd64.tar.gz"
      sha256 "d835d426b8fcc050ad3309488433018f04c1c91fa604b4492ab7d4568de3b2f8"
    end
  end

  def install
    bin.install "pig"
  end

  test do
    assert_match "pig version #{version}", shell_output("#{bin}/pig version")
    assert_match "PostgreSQL", shell_output("#{bin}/pig --help")
  end
end
