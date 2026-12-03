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
      url "https://github.com/jaqx0r/mtail/releases/download/v3.4.23/mtail_3.4.23_darwin_arm64.tar.gz"
      sha256 "1dcad74f9be193e348aaa566297ebc3ce0273dd487d29376b7835fdb5a0da0d5"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/jaqx0r/mtail/releases/download/v3.4.23/mtail_3.4.23_darwin_amd64.tar.gz"
      sha256 "c43356610cb9db6422da27dc58ba8f3388a72f8f69a1b029d02f958a0df560ce"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/jaqx0r/mtail/releases/download/v3.4.23/mtail_3.4.23_linux_arm64.tar.gz"
      sha256 "8154e31219f24d795cdb4eae807a6717ad4613656a5228903ef99e7fc99b72f8"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/jaqx0r/mtail/releases/download/v3.4.23/mtail_3.4.23_linux_amd64.tar.gz"
      sha256 "2d35b0efc1c3eb3d6da5e3c94a0512ccacb7341050b01dd20113055fdf22303d"
    end
  end

  def install
    bin.install "mtail"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mtail --version 2>&1")
  end
end
