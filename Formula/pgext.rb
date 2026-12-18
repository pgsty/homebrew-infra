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
      url "https://github.com/pgsty/pgext/releases/download/v1.11.2/pgext-v1.11.2.darwin-arm64.tar.gz"
      sha256 "ab5aa5d179482e97c9dd584b97e78f8da66006c0fd687f864f96fac9687a9f46"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/pgext/releases/download/v1.11.2/pgext-v1.11.2.darwin-amd64.tar.gz"
      sha256 "77225cd08e111d7874898e8a9ae30ab8e99fa2ad48ee3183b5b0be46ae526f6b"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/pgext/releases/download/v1.11.2/pgext-v1.11.2.linux-arm64.tar.gz"
      sha256 "6481a05464658b3da39503c8a5c1d4c4bd7ae5d7e80a24dbfa19e79545061619"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/pgext/releases/download/v1.11.2/pgext-v1.11.2.linux-amd64.tar.gz"
      sha256 "67d7a6bf3e085f700053f7545cdc2268398400dadb0b26acbdade019b7484ea8"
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
