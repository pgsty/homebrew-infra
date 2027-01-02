# typed: strict
# frozen_string_literal: true

class Pgschema < Formula
  desc "PostgreSQL declarative schema migration tool"
  homepage "https://www.pgschema.com"
  license "Apache-2.0"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/pgplex/pgschema/releases/download/v3.0.1/pgschema-3.0.1-darwin-arm64", using: :nounzip
      sha256 "8c9e38eb53ac54db74d78cd249c547aa73784414eb15ec0791ae4fabb9a1382f"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgplex/pgschema/releases/download/v3.0.1/pgschema-3.0.1-darwin-amd64", using: :nounzip
      sha256 "ae54ba6d159c6091dc8decca20ab988937b5be51b4a27f8a14db648f376cda4d"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgplex/pgschema/releases/download/v3.0.1/pgschema-3.0.1-linux-arm64", using: :nounzip
      sha256 "3a75bfe38287a04c8b72557578c508887c715bc0d544725860b4b125a04bf5a6"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgplex/pgschema/releases/download/v3.0.1/pgschema-3.0.1-linux-amd64", using: :nounzip
      sha256 "fa2efcd93f08cab36cc4c06081582797519f1cf3c9c5966bb673602aed739c8e"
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
