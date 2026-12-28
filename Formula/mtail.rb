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
      url "https://github.com/jaqx0r/mtail/releases/download/v3.6.0/mtail_3.6.0_darwin_arm64.tar.gz"
      sha256 "7ad0b4996e20a0d291d5b2a6886ee167fc9f099b4c7ef32a210a0ccea4e21a1c"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/jaqx0r/mtail/releases/download/v3.6.0/mtail_3.6.0_darwin_amd64.tar.gz"
      sha256 "6a91163a405e4b52850955ad833376045d24b5d4e7c22a4919c68dff3a6ba248"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/jaqx0r/mtail/releases/download/v3.6.0/mtail_3.6.0_linux_arm64.tar.gz"
      sha256 "3bd7dae234766e567188c7b421f20a573a9efa7a4b6fb61759bb5e6a8ad59ccc"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/jaqx0r/mtail/releases/download/v3.6.0/mtail_3.6.0_linux_amd64.tar.gz"
      sha256 "ba4879aa2bb89c43dc2ca873899fc2d9eb51b069a52416ccaf9b97ead03fbaff"
    end
  end

  def install
    bin.install "mtail"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mtail --version 2>&1")
  end
end
