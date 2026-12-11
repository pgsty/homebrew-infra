# typed: strict
# frozen_string_literal: true

class Pgschema < Formula
  desc "PostgreSQL declarative schema migration tool"
  homepage "https://www.pgschema.com"
  license "Apache-2.0"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/pgplex/pgschema/releases/download/v2.0.1/pgschema-2.0.1-darwin-arm64", using: :nounzip
      sha256 "2e0e92324456dcc10beb4b6db71574173e1e549a9f1fa9e7e9ac64bd2024c7f2"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgplex/pgschema/releases/download/v2.0.1/pgschema-2.0.1-darwin-amd64", using: :nounzip
      sha256 "2bee2e3ac48c4bcce0d7c4791954e2b7abede5ef378c800d485a815401b0e5ad"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgplex/pgschema/releases/download/v2.0.1/pgschema-2.0.1-linux-arm64", using: :nounzip
      sha256 "5fcf4c6a3fc9b6ec8ab3d9eb60f4c30943e034136f9a6acbaa32b5dffd5b9d4c"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgplex/pgschema/releases/download/v2.0.1/pgschema-2.0.1-linux-amd64", using: :nounzip
      sha256 "de5999f118e9b504b38d4edf0185b889865d406ac6594128ade0c08b94fec2ea"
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
