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
      url "https://github.com/jaqx0r/mtail/releases/download/v3.5.2/mtail_3.5.2_darwin_arm64.tar.gz"
      sha256 "37a883b7dc4c2d1183745722ec755b8cc99f48510a55f733fbf0bbcb5478aef3"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/jaqx0r/mtail/releases/download/v3.5.2/mtail_3.5.2_darwin_amd64.tar.gz"
      sha256 "d95527003ee0ab3d13763e78ee670a33e384f89da8e1cf71459456e043fdf568"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/jaqx0r/mtail/releases/download/v3.5.2/mtail_3.5.2_linux_arm64.tar.gz"
      sha256 "c3651d2fa6b8851a81101418e91527060a5cb12a5b317f10e97e0e12d2af6aec"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/jaqx0r/mtail/releases/download/v3.5.2/mtail_3.5.2_linux_amd64.tar.gz"
      sha256 "200066e1d983c9081aad2a7c7a38bc5b813b59f092f21671ab5694835a0c19f1"
    end
  end

  def install
    bin.install "mtail"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mtail --version 2>&1")
  end
end
