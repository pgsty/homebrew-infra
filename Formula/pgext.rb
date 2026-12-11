# typed: strict
# frozen_string_literal: true

class Pgext < Formula
  desc "PostgreSQL extension builder and catalog CLI"
  homepage "https://pgext.cloud"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      # update: darwin_arm64
      url "https://github.com/pgsty/pgext/releases/download/v1.10.0/pgext-v1.10.0.darwin-arm64.tar.gz"
      sha256 "30e189269441849ca21f211ecca0746cd678b1aeea3713914cfcef796eabcb5f"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/pgext/releases/download/v1.10.0/pgext-v1.10.0.darwin-amd64.tar.gz"
      sha256 "ea2ab35bd4a97aba523ec67c6e730e49d4080d9cd499d4023bcea0edf8d0b97e"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/pgext/releases/download/v1.10.0/pgext-v1.10.0.linux-arm64.tar.gz"
      sha256 "bdd0b77bcaa2647e9ea0f6b111150604f4fb9c3f483d2177eccf55218ab11793"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/pgext/releases/download/v1.10.0/pgext-v1.10.0.linux-amd64.tar.gz"
      sha256 "6ee0cb557608bd613494a68df5dcf3dcdf2be027a90d30aaacc4f8a2b5e8f17a"
    end
  end

  def install
    bin.install "pgext"
  end

  def caveats
    <<~EOS
      Preview Linux package repositories without a local database:
        pgext repo show pgdg pigsty --platform u24.arm64

      Extension package builds require a supported Linux builder.
      The local catalog server requires PostgreSQL; set PGURL before running:
        pgext init
        pgext serve
    EOS
  end

  test do
    assert_match "pgext version #{version}", shell_output("#{bin}/pgext --version")
    output = JSON.parse(shell_output("#{bin}/pgext repo list pgdg --platform u24.arm64 --json"))
    assert_equal true, output["success"]
    assert_equal "list", output["action"]
    refute_empty output["repositories"]
  end
end
