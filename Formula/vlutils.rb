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
      url "https://github.com/VictoriaMetrics/VictoriaLogs/releases/download/v1.57.0/vlutils-darwin-arm64-v1.57.0.tar.gz"
      sha256 "1e76eb89bad070b59ae851ba21cb420e97229a72eea04f7f65a892dd2b866803"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/VictoriaMetrics/VictoriaLogs/releases/download/v1.57.0/vlutils-darwin-amd64-v1.57.0.tar.gz"
      sha256 "08b843a1309a66ce40eadad540309a2c8d26b3c0bce3cfaa84f0bd08d329fd84"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/VictoriaMetrics/VictoriaLogs/releases/download/v1.57.0/vlutils-linux-arm64-v1.57.0.tar.gz"
      sha256 "df73871f96e56d8279bd16043df1b35007616f55c4d7e1edf5a7bd03c03f727d"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/VictoriaMetrics/VictoriaLogs/releases/download/v1.57.0/vlutils-linux-amd64-v1.57.0.tar.gz"
      sha256 "67f7d3088925e38785639f1f630ab9b57050b22417b8955b8e14824a521d9af9"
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
