# typed: strict
# frozen_string_literal: true

class Pgschema < Formula
  desc "PostgreSQL declarative schema migration tool"
  homepage "https://www.pgschema.com"
  license "Apache-2.0"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/pgplex/pgschema/releases/download/v2.0.2/pgschema-2.0.2-darwin-arm64", using: :nounzip
      sha256 "f213b4bee1e613dd9be17fbe958b5e19ba751ee1e3400e0a176312728c5b3029"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgplex/pgschema/releases/download/v2.0.2/pgschema-2.0.2-darwin-amd64", using: :nounzip
      sha256 "a69a3b4bbfce5bb2906c4cf8c237969ef5ebe547489895b91c90a69e09dfff35"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgplex/pgschema/releases/download/v2.0.2/pgschema-2.0.2-linux-arm64", using: :nounzip
      sha256 "ae4149ded4920f99b484dbdbe39542828aa3306c8d8ec4c5416874a446f91ee7"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgplex/pgschema/releases/download/v2.0.2/pgschema-2.0.2-linux-amd64", using: :nounzip
      sha256 "6cb796263b7b1ea52f56c423486852d0c6ca4fbeb5601a776b5162e1150144fc"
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
