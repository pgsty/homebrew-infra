# typed: strict
# frozen_string_literal: true

class Vlutils < Formula
  desc "Log forwarding and interactive query tools for VictoriaLogs"
  homepage "https://docs.victoriametrics.com/victorialogs/"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      # update: darwin_arm64
      url "https://github.com/VictoriaMetrics/VictoriaLogs/releases/download/v1.56.0/vlutils-darwin-arm64-v1.56.0.tar.gz"
      sha256 "754c3f2b35a4458f67b8bf1235f6b4af64552b9844e0b4aafa4ae18d941cf63b"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/VictoriaMetrics/VictoriaLogs/releases/download/v1.56.0/vlutils-darwin-amd64-v1.56.0.tar.gz"
      sha256 "403841c5698a2d646a53b9cce8913ce9ed5ba6bf35aef649cceb41e9c98f080d"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/VictoriaMetrics/VictoriaLogs/releases/download/v1.56.0/vlutils-linux-arm64-v1.56.0.tar.gz"
      sha256 "223dc43a825173ab4fa9075ba0fea9f67812c83ed7bafa038294e0bfcea9da38"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/VictoriaMetrics/VictoriaLogs/releases/download/v1.56.0/vlutils-linux-amd64-v1.56.0.tar.gz"
      sha256 "566a71407e95816c0245289abe3f252342436b27ebc512c6cf4028efc396d84a"
    end
  end

  def install
    %w[vlagent vlogscli].each do |command|
      bin.install "#{command}-prod" => command
    end
  end

  test do
    %w[vlagent vlogscli].each do |command|
      assert_match version.to_s, shell_output("#{bin}/#{command} --version 2>&1")
    end
  end
end
