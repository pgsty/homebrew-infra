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
      url "https://github.com/pgsty/pig/releases/download/v1.14.0/pig-v1.14.0.darwin-arm64.tar.gz"
      sha256 "281f64f66faaf10b59483b72bfb712285d6b1331815a91f33e1a32539b7fbc16"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/pig/releases/download/v1.14.0/pig-v1.14.0.darwin-amd64.tar.gz"
      sha256 "bbb898dc7572518ddeebac05fa8bd04370733b0503d24cbf30d6d46192eea232"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/pig/releases/download/v1.14.0/pig-v1.14.0.linux-arm64.tar.gz"
      sha256 "0f3f785963028ec0000eb440960c8fa60bbe179ab1bef7d708a0e104d4826b80"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/pig/releases/download/v1.14.0/pig-v1.14.0.linux-amd64.tar.gz"
      sha256 "c3ea2b3a1451c8218e08690b56c6b50a499196bdaf1becb7ffa7ab44ca251db5"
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
