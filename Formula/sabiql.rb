# typed: strict
# frozen_string_literal: true

class Sabiql < Formula
  desc "Modern terminal SQL client for PostgreSQL"
  homepage "https://github.com/riii111/sabiql"
  license "MIT"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/riii111/sabiql/releases/download/v3.4.0/sabiql-aarch64-apple-darwin.tar.gz"
      sha256 "124a6faa44c46d49c9da044fa732533d55443655207b521a1a9e81b3a2056224"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/riii111/sabiql/releases/download/v3.4.0/sabiql-x86_64-apple-darwin.tar.gz"
      sha256 "7b996cbd3fedeb1d821740fc45ad45151a24107119f3b9674be4d22943a572df"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/riii111/sabiql/releases/download/v3.4.0/sabiql-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0e1abd41f4d297f1ece3b58a83d01f56841829813966f18f9460033f82264431"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/riii111/sabiql/releases/download/v3.4.0/sabiql-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d0f19e40c258d5884be80466febad5e85720aba13ea3af6faaee066cb1c0622c"
    end
  end

  def install
    bin.install "sabiql"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sabiql --version 2>&1")
  end
end
