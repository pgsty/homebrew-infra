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
      url "https://github.com/jaqx0r/mtail/releases/download/v3.5.1/mtail_3.5.1_darwin_arm64.tar.gz"
      sha256 "6c712a8b216ad1c3b2ef00f7052f310f87c9bcbd861b1a91781af993cf7e95f9"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/jaqx0r/mtail/releases/download/v3.5.1/mtail_3.5.1_darwin_amd64.tar.gz"
      sha256 "c493e50afcb0d3aa7fa1c041a7582561b78de89169d557ce80908c1df75925d2"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/jaqx0r/mtail/releases/download/v3.5.1/mtail_3.5.1_linux_arm64.tar.gz"
      sha256 "780ae200007421200083de4dda19567d00a75a81df3ab812c9687d45238e7b00"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/jaqx0r/mtail/releases/download/v3.5.1/mtail_3.5.1_linux_amd64.tar.gz"
      sha256 "733cd50bcec4beba34d336d7f07032dc7b7346ee57ae2fd38f5a62d7e6e227e4"
    end
  end

  def install
    bin.install "mtail"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mtail --version 2>&1")
  end
end
