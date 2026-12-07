# typed: strict
# frozen_string_literal: true

class Mtail < Formula
  desc "Extract monitoring data from application logs"
  homepage "https://github.com/jaqx0r/mtail"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      # update: darwin_arm64
      url "https://github.com/jaqx0r/mtail/releases/download/v3.5.0/mtail_3.5.0_darwin_arm64.tar.gz"
      sha256 "cb4cc8eeea4ce2119a96d09a49ba87efa12f98e20479787c1c40ffaf2d76d4aa"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/jaqx0r/mtail/releases/download/v3.5.0/mtail_3.5.0_darwin_amd64.tar.gz"
      sha256 "bf3629a195f658e6bfd9b3588d100519a0fb2a60a07fe29b356d160a8827b902"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/jaqx0r/mtail/releases/download/v3.5.0/mtail_3.5.0_linux_arm64.tar.gz"
      sha256 "80dab462995d28dbb2b068f229faab770b4b9c10b5a40a20e4b890ff7e64f566"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/jaqx0r/mtail/releases/download/v3.5.0/mtail_3.5.0_linux_amd64.tar.gz"
      sha256 "8177ac92873304231875aee71300f070c8f9b6486bd97f6e3b89f345365aeda1"
    end
  end

  def install
    bin.install "mtail"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mtail --version 2>&1")
  end
end
