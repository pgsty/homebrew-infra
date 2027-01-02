# typed: strict
# frozen_string_literal: true

class Pgbot < Formula
  desc "PostgreSQL diagnostics with baseline comparisons and JSON output"
  homepage "https://github.com/pgrundev/pgbot"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      # update: darwin_arm64
      url "https://github.com/pgrundev/pgbot/releases/download/v0.13.1/pgbot_0.13.1_darwin_arm64.tar.gz"
      sha256 "a8f200b413206a13de9d2eb73c13c3e4e0650ed94f0a0c879b41710068b00de9"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgrundev/pgbot/releases/download/v0.13.1/pgbot_0.13.1_darwin_amd64.tar.gz"
      sha256 "c3ce9e53b9cc00c95693ebd3e42ac0247ca97f7f46b83de37ead5320105caa4f"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgrundev/pgbot/releases/download/v0.13.1/pgbot_0.13.1_linux_arm64.tar.gz"
      sha256 "20e2af37a611e4379bd979aaa11f46581dfadb1e6b9a621b56512f6d82a5550c"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgrundev/pgbot/releases/download/v0.13.1/pgbot_0.13.1_linux_amd64.tar.gz"
      sha256 "633cf008dd0ae929cebff07047182aa43fd38225d5d79437bfe86501c36c46db"
    end
  end

  def install
    bin.install "pgbot"
    doc.install "README.md"
  end

  test do
    assert_match "pgbot version #{version}", shell_output("#{bin}/pgbot --version")
    assert_match "pg_stat_user_tables", shell_output("#{bin}/pgbot explain-finding low_hot_update_ratio")
  end
end
