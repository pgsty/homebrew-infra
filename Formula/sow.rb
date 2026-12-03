# typed: strict
# frozen_string_literal: true

class Sow < Formula
  desc "Local RPM and DEB software repository manager"
  homepage "https://github.com/pgsty/sow"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      # update: darwin_arm64
      url "https://github.com/pgsty/sow/releases/download/v0.9.0/sow_0.9.0_darwin_arm64.tar.gz"
      sha256 "1d0011597c1e39799e12d8ffd7d1616ef90c835f5675b7b97cc397e7d7d93fd2"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/sow/releases/download/v0.9.0/sow_0.9.0_darwin_amd64.tar.gz"
      sha256 "3dc63c798a99593ab38f83ab6e8cef3b771e597a91f106751298038b069bbbd7"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/sow/releases/download/v0.9.0/sow_0.9.0_linux_arm64.tar.gz"
      sha256 "15cca2d9e90016ef2f345f33b3182245db60ad074fc93756e0ee1436e97b7443"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/sow/releases/download/v0.9.0/sow_0.9.0_linux_amd64.tar.gz"
      sha256 "2e5210cfdd771f7042889ed22df5fcde408bb3d412ede69cbf601ec2a8eaacdc"
    end
  end

  def install
    bin.install "sow"
    doc.install "LICENSE"
  end

  test do
    assert_match "sow #{version}", shell_output("#{bin}/sow version")
    assert_match "repository", shell_output("#{bin}/sow --help")
  end
end
