# typed: strict
# frozen_string_literal: true

class VictoriaMetricsCluster < Formula
  desc "Ingestion, query and storage services for a VictoriaMetrics cluster"
  homepage "https://docs.victoriametrics.com/victoriametrics/cluster-victoriametrics/"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      # update: darwin_arm64
      url "https://github.com/VictoriaMetrics/VictoriaMetrics/releases/download/v1.159.0/victoria-metrics-darwin-arm64-v1.159.0-cluster.tar.gz"
      sha256 "fe72291ab5c676af31278888073989e19c92a41f7ff4903ea79ad78cafbb8ea7"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/VictoriaMetrics/VictoriaMetrics/releases/download/v1.159.0/victoria-metrics-darwin-amd64-v1.159.0-cluster.tar.gz"
      sha256 "98bbcf1ed676c881cfda03386b8920ee563123cf212f5e21c281e6891b95aaff"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/VictoriaMetrics/VictoriaMetrics/releases/download/v1.159.0/victoria-metrics-linux-arm64-v1.159.0-cluster.tar.gz"
      sha256 "4b8c88f20a0897e23d1ef39bbc946a9c246e759d714e50fb99b81b0f0188703e"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/VictoriaMetrics/VictoriaMetrics/releases/download/v1.159.0/victoria-metrics-linux-amd64-v1.159.0-cluster.tar.gz"
      sha256 "3fb6e6c318af9c76a84018fb04a01bbb90898f101818e3589940f64c26cb208a"
    end
  end

  def install
    %w[vminsert vmselect vmstorage].each do |command|
      bin.install "#{command}-prod" => command
    end
  end

  test do
    %w[vminsert vmselect vmstorage].each do |command|
      assert_match version.to_s, shell_output("#{bin}/#{command} --version 2>&1")
    end
  end
end
