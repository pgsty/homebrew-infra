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
      url "https://github.com/VictoriaMetrics/VictoriaMetrics/releases/download/v1.159.0/vmutils-darwin-arm64-v1.159.0.tar.gz"
      sha256 "32ba26ff32e22fe8221285e1d31672d1b8af59ff39ffc06f25c4b72edcc527d4"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/VictoriaMetrics/VictoriaMetrics/releases/download/v1.159.0/vmutils-darwin-amd64-v1.159.0.tar.gz"
      sha256 "2ea36da22fba791a1a571b947155d1a95aa3dc47af4e08eeebb511f60ecdf3c1"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/VictoriaMetrics/VictoriaMetrics/releases/download/v1.159.0/vmutils-linux-arm64-v1.159.0.tar.gz"
      sha256 "314c108d5858f5c8e1d5c3fa21cfb2fb77594374926ad0a9c646b921cdf26b16"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/VictoriaMetrics/VictoriaMetrics/releases/download/v1.159.0/vmutils-linux-amd64-v1.159.0.tar.gz"
      sha256 "e1a46285b8336b9f626a4e4291c8dc51d690f69e2dc7405bc6c14ec052c8715b"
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
