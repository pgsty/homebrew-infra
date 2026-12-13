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
      url "https://github.com/pgsty/pgext/releases/download/v1.11.0/pgext-v1.11.0.darwin-arm64.tar.gz"
      sha256 "82b4738bfaf9769e1e0c25e721e628607074982e647ec5b5377db58647ea35f7"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/pgext/releases/download/v1.11.0/pgext-v1.11.0.darwin-amd64.tar.gz"
      sha256 "1a1abc1356dad95070361ed97ffdca4841c40958db6fb242063107b16b66f587"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/pgext/releases/download/v1.11.0/pgext-v1.11.0.linux-arm64.tar.gz"
      sha256 "ffaaefec1879ed8289ee694ef828134553d94592363330aff8d4cc22237d6c67"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/pgext/releases/download/v1.11.0/pgext-v1.11.0.linux-amd64.tar.gz"
      sha256 "6e705ca79a9307e2b71bcf7e40ecf773cc7cd976cda6f732e8119f536bbf5746"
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
