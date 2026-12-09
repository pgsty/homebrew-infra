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
      url "https://github.com/pgsty/sow/releases/download/v0.9.1/sow_0.9.1_darwin_arm64.tar.gz"
      sha256 "7393f9e4fd952d34b7844d9984ad4f351eac8179710a270422b203b14ae5bdb0"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/sow/releases/download/v0.9.1/sow_0.9.1_darwin_amd64.tar.gz"
      sha256 "8184e89fdaf997f5fb43b3952c393999f08cad69e3d38aebdab1c3098827132e"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/sow/releases/download/v0.9.1/sow_0.9.1_linux_arm64.tar.gz"
      sha256 "466f1642c5a674f713e7256fe2e43b4105c3f59657ab44e35b454c2e1b9b7f5e"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/sow/releases/download/v0.9.1/sow_0.9.1_linux_amd64.tar.gz"
      sha256 "48f53104d8ed7ef9ba1ece708263ab2c9d6a7b6b01d1ab5f28d182fbc4d2cbc9"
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
