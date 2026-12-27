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
      url "https://github.com/pgsty/pig/releases/download/v1.15.0/pig-v1.15.0.darwin-arm64.tar.gz"
      sha256 "64a83b03baf8170779dfd6744c6eb64ff1ebfe7b9adfc150aeae68efda00f148"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/pig/releases/download/v1.15.0/pig-v1.15.0.darwin-amd64.tar.gz"
      sha256 "1f2327f396f4d75a0cd4fdba0b6d6c4bc5e597466d4ae024993f58a44be82ebe"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/pig/releases/download/v1.15.0/pig-v1.15.0.linux-arm64.tar.gz"
      sha256 "ad5bb50801ecbcc816aba2fbb6193cc722dab179f7bc1f38cc8a8f90f120f3c8"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/pig/releases/download/v1.15.0/pig-v1.15.0.linux-amd64.tar.gz"
      sha256 "4096c2a582b16e6890c8258bec9eaff788851bcc71b6a0b2756d2f627ec56ae7"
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
