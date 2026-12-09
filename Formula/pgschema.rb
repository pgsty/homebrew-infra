# typed: strict
# frozen_string_literal: true

class Pgschema < Formula
  desc "PostgreSQL declarative schema migration tool"
  homepage "https://www.pgschema.com"
  license "Apache-2.0"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/pgplex/pgschema/releases/download/v2.0.0/pgschema-2.0.0-darwin-arm64", using: :nounzip
      sha256 "806e64e8afc89eb5cdb064ac8dfb8d0f04927b0a024bef87dcc0650a983ffd46"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgplex/pgschema/releases/download/v2.0.0/pgschema-2.0.0-darwin-amd64", using: :nounzip
      sha256 "533fd9901550df211d405ad1112435b95674d018e9837794145e1b85ce0413d0"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgplex/pgschema/releases/download/v2.0.0/pgschema-2.0.0-linux-arm64", using: :nounzip
      sha256 "7cd84e34a092c7ae00d29dc142ae8d5d2842207a459a091c75e194709e4eccd6"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgplex/pgschema/releases/download/v2.0.0/pgschema-2.0.0-linux-amd64", using: :nounzip
      sha256 "c107082f4b79fe8eef68ce77f03feeb170ef6120e949967af4622bbb99342fd0"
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
