# typed: strict
# frozen_string_literal: true

class Pgschema < Formula
  desc "PostgreSQL declarative schema migration tool"
  homepage "https://www.pgschema.com"
  license "Apache-2.0"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/pgplex/pgschema/releases/download/v2.1.0/pgschema-2.1.0-darwin-arm64", using: :nounzip
      sha256 "1d76be0108db84b60ddebcb9fced89cc38fa4f0ed20d31099ce9465422468359"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgplex/pgschema/releases/download/v2.1.0/pgschema-2.1.0-darwin-amd64", using: :nounzip
      sha256 "68eb6131b0a3b3c31dffc6b0f58ee519bb8404f8a1df5ea4dbee0ae897991b2e"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgplex/pgschema/releases/download/v2.1.0/pgschema-2.1.0-linux-arm64", using: :nounzip
      sha256 "a9282a5e2ae1cc6a8de36414313eff2661c295f8def4a602ea14918ba35c4e72"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgplex/pgschema/releases/download/v2.1.0/pgschema-2.1.0-linux-amd64", using: :nounzip
      sha256 "22f545f8674cfb842cc0ce781513633e885d0fb0542f9757dafd0aacbaaa970d"
    end
  end

  def install
    platform = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "pgschema-#{version}-#{platform}-#{arch}" => "pgschema"
    chmod 0755, bin/"pgschema"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pgschema --version 2>&1").strip
  end
end
