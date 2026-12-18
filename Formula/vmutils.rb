# typed: strict
# frozen_string_literal: true

class Vmutils < Formula
  desc "Monitoring, backup and migration tools for VictoriaMetrics"
  homepage "https://victoriametrics.com/"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      # update: darwin_arm64
      url "https://github.com/VictoriaMetrics/VictoriaMetrics/releases/download/v1.158.0/vmutils-darwin-arm64-v1.158.0.tar.gz"
      sha256 "e699be2f47038eb84fae86b44e00a74132e7cddbc85656c87cf5d4ac70865438"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/VictoriaMetrics/VictoriaMetrics/releases/download/v1.158.0/vmutils-darwin-amd64-v1.158.0.tar.gz"
      sha256 "b2c5a5638d76b5be0c47463366655f40cfdada4a5af4642c58982675e0ae8227"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/VictoriaMetrics/VictoriaMetrics/releases/download/v1.158.0/vmutils-linux-arm64-v1.158.0.tar.gz"
      sha256 "f7f397cc13a1e7da64acf979ee78efd446d87ecc9a3988451317c3481c590b72"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/VictoriaMetrics/VictoriaMetrics/releases/download/v1.158.0/vmutils-linux-amd64-v1.158.0.tar.gz"
      sha256 "1da7a2f0011b1ef80dce5b5fd58e5b1d9f864088802785ba63b7d92f950b5334"
    end
  end

  def install
    %w[vmagent vmalert vmalert-tool vmauth vmbackup vmctl vmrestore].each do |command|
      bin.install "#{command}-prod" => command
    end
  end

  test do
    %w[vmagent vmalert vmalert-tool vmauth vmbackup vmctl vmrestore].each do |command|
      assert_match version.to_s, shell_output("#{bin}/#{command} --version 2>&1")
    end
  end
end
