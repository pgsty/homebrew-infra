# typed: strict
# frozen_string_literal: true

class Sabiql < Formula
  desc "Modern terminal SQL client for PostgreSQL"
  homepage "https://github.com/riii111/sabiql"
  license "MIT"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/riii111/sabiql/releases/download/v3.3.0/sabiql-aarch64-apple-darwin.tar.gz"
      sha256 "e59ae2e94d78aaf73ad7b21ab1a7b22e599d26627d3fcb7cf8a4a639f7431d5c"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/riii111/sabiql/releases/download/v3.3.0/sabiql-x86_64-apple-darwin.tar.gz"
      sha256 "1ee20e7c0a629399191b8a663bce7d19fbd0ed307e32d9c3fbe0bc15e3df1526"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/riii111/sabiql/releases/download/v3.3.0/sabiql-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1474c6215eb8477da66cddf2b396d3e6d1debd2cbc978902f364280f2be8ba82"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/riii111/sabiql/releases/download/v3.3.0/sabiql-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "19f200283669790a93023146b3b8b978eff4ac7f744590b84aa4b28b6bef8aaf"
    end
  end

  def install
    bin.install "sabiql"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sabiql --version 2>&1")
  end
end
