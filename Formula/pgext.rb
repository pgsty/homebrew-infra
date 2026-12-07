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
      url "https://github.com/pgsty/pgext/releases/download/v1.9.0/pgext-v1.9.0.darwin-arm64.tar.gz"
      sha256 "cbd58781eb383483a09f681d5ecead70a5d7a4874a36b2351ee43c3a430715a7"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/pgext/releases/download/v1.9.0/pgext-v1.9.0.darwin-amd64.tar.gz"
      sha256 "a7270aa9812ef136d56b55696f5f8d9afa52f8a269c77e020a2e1d08e6d10236"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/pgext/releases/download/v1.9.0/pgext-v1.9.0.linux-arm64.tar.gz"
      sha256 "df1a80aa318af6e3dcd81306e7260d34c86d90c617fc56e3247406031aaea82a"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/pgext/releases/download/v1.9.0/pgext-v1.9.0.linux-amd64.tar.gz"
      sha256 "80f91b5bcee300f0606269b820d6b6c7ff007d68c2a8975d42218dad67db2ed8"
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
