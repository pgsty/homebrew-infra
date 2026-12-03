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
      url "https://github.com/pgsty/pgext/releases/download/v1.8.0/pgext-v1.8.0.darwin-arm64.tar.gz"
      sha256 "f55d15b79f120b3535000000f4777eb609b2385da57baa8a7b96fa62878c0ab1"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/pgext/releases/download/v1.8.0/pgext-v1.8.0.darwin-amd64.tar.gz"
      sha256 "d5e346e859ff6e6ee3dbf1fbaa3b39ab1f7d0896d796d7450bfad03022a8b00d"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/pgext/releases/download/v1.8.0/pgext-v1.8.0.linux-arm64.tar.gz"
      sha256 "d05fc78a1ff24d80270a1c02d187e3b9089601cad8a47e6a446567b34488307b"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/pgext/releases/download/v1.8.0/pgext-v1.8.0.linux-amd64.tar.gz"
      sha256 "6fb1647d18c1bb1f1ab0484370c8fabfce2c99800edde75c9959efd37dce7698"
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
