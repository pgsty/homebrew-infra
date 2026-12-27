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
      url "https://github.com/pgsty/pgext/releases/download/v1.12.0/pgext-v1.12.0.darwin-arm64.tar.gz"
      sha256 "009a9a5af678d3be78b8b389663ba7029c96aae96de7b4179a42c95ff159f6c8"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/pgext/releases/download/v1.12.0/pgext-v1.12.0.darwin-amd64.tar.gz"
      sha256 "f8280096cfa5fc7dd3d257a8b61cc968421a1067ff5cf248361087588f688068"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/pgext/releases/download/v1.12.0/pgext-v1.12.0.linux-arm64.tar.gz"
      sha256 "76d0db9bf1e53abe40713803b3d3d0a8c4e0a4d0e402963bd72ee690c38049ac"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/pgext/releases/download/v1.12.0/pgext-v1.12.0.linux-amd64.tar.gz"
      sha256 "d964f3187eb6746aaa82bc9dcd88e759d530f26c4692ff7a6b76d0ab32013640"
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
