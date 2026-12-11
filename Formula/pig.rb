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
      url "https://github.com/pgsty/pig/releases/download/v1.13.0/pig-v1.13.0.darwin-arm64.tar.gz"
      sha256 "db9fa75c408ab6f45df3b92543dd4952aa9434a6be9b309fa09663edcb58f007"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/pig/releases/download/v1.13.0/pig-v1.13.0.darwin-amd64.tar.gz"
      sha256 "89282ccfc66410fda7ec6ce6ffd8e83f2c3a7be6eb32ffbaa41eae79e8e7ad19"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/pig/releases/download/v1.13.0/pig-v1.13.0.linux-arm64.tar.gz"
      sha256 "fd668088d594b66fdb4295d1012d3e6ad68dd4ea0e94fe1b7eb906ba1cce0785"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/pig/releases/download/v1.13.0/pig-v1.13.0.linux-amd64.tar.gz"
      sha256 "69a7cde919f7c648971f15d822d886cc87b4920bbdd771fc4bcfac748a732703"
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
