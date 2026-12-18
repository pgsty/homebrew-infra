# typed: strict
# frozen_string_literal: true

class Tigerfs < Formula
  desc "Mount PostgreSQL databases as filesystems"
  homepage "https://tigerfs.io/"
  license "MIT"

  on_macos do
    depends_on macos: :monterey

    on_arm do
      # update: darwin_arm64
      url "https://github.com/timescale/tigerfs/releases/download/v0.7.0/tigerfs_Darwin_arm64.tar.gz"
      sha256 "5093a167654626d6d04b9dbe78cb29c385f1621a1c68160a1cbd75014afcc78d"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/timescale/tigerfs/releases/download/v0.7.0/tigerfs_Darwin_x86_64.tar.gz"
      sha256 "c62f7017e63750de4ae9375fb9becb1a50f0006ed44dfaee23d697f806094df9"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/timescale/tigerfs/releases/download/v0.7.0/tigerfs_Linux_arm64.tar.gz"
      sha256 "3527c554203f8bacc0a2104c1a6905ac60233e980dfa488cb03693ad061e1033"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/timescale/tigerfs/releases/download/v0.7.0/tigerfs_Linux_x86_64.tar.gz"
      sha256 "fe30c217a5467003d4a9c8602d0f46ce2a59fe14ba142934137bffb36f965a7d"
    end
  end

  def install
    bin.install "tigerfs"
    doc.install "README.md"
  end

  def caveats
    <<~EOS
      TigerFS mounts PostgreSQL databases over NFS on macOS and FUSE on Linux.
      On Linux, provide access to /dev/fuse and install the system FUSE 3 mount helper.
      See `tigerfs mount --help` for connection options and read-only mounts.
    EOS
  end

  test do
    assert_match "TigerFS #{version}", shell_output("#{bin}/tigerfs version")
    assert_match "--read-only", shell_output("#{bin}/tigerfs mount --help")
  end
end
