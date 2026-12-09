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
      url "https://github.com/pgsty/pgext/releases/download/v1.9.2/pgext-v1.9.2.darwin-arm64.tar.gz"
      sha256 "cf309b0f058067eabc45aaf226842a9e2a01e071ed6887ce9152d3a82e72f8ed"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/pgext/releases/download/v1.9.2/pgext-v1.9.2.darwin-amd64.tar.gz"
      sha256 "271137c2f21b6b611c3f950c21a134eb709b319703d066d7eaac5297f2921d4a"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/pgext/releases/download/v1.9.2/pgext-v1.9.2.linux-arm64.tar.gz"
      sha256 "8855eec5cdde31cf357ee56ff05637290ae485abf76cc784ace7cb988943df40"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/pgext/releases/download/v1.9.2/pgext-v1.9.2.linux-amd64.tar.gz"
      sha256 "46ed94e54b0f98c3e1107135d624c832ace9d0958cfbf3d6afbdf5aa7002fe21"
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
