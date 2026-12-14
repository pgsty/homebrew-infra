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
      url "https://github.com/pgsty/sow/releases/download/v0.10.0/sow_0.10.0_darwin_arm64.tar.gz"
      sha256 "18b5c720db068b6de01c25b6f94fd1ee68dc0e49d3f80a8400f99785e434146e"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/sow/releases/download/v0.10.0/sow_0.10.0_darwin_amd64.tar.gz"
      sha256 "5da42750dbcf169de2c2327c123de9e1e53e74dec9534ed1e2445080ccd7c485"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/sow/releases/download/v0.10.0/sow_0.10.0_linux_arm64.tar.gz"
      sha256 "a947015478fcfb48aa42dda981328336533d9adef1575fe0b45af1c7abb504d7"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/sow/releases/download/v0.10.0/sow_0.10.0_linux_amd64.tar.gz"
      sha256 "b8082dcfef196dbcd797eb1d3e82949e55df4a193f61084999ce3408ede66b66"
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
