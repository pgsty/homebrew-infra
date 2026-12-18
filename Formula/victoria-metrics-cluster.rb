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
      url "https://github.com/VictoriaMetrics/VictoriaMetrics/releases/download/v1.158.0/victoria-metrics-darwin-arm64-v1.158.0-cluster.tar.gz"
      sha256 "9a1750c9353acdf0e4a24bd39f1b2647de1f290045ba80b96ae14da8e962d58d"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/VictoriaMetrics/VictoriaMetrics/releases/download/v1.158.0/victoria-metrics-darwin-amd64-v1.158.0-cluster.tar.gz"
      sha256 "75e08cc8a441fff26ff597563a4bcc4e2a71312e00451cd6e67e6a1e33ee20a2"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/VictoriaMetrics/VictoriaMetrics/releases/download/v1.158.0/victoria-metrics-linux-arm64-v1.158.0-cluster.tar.gz"
      sha256 "b82b11c0262f0adadbcf96bc66a1e042bb3333c1fbe18dd21cd6a1206e6083d8"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/VictoriaMetrics/VictoriaMetrics/releases/download/v1.158.0/victoria-metrics-linux-amd64-v1.158.0-cluster.tar.gz"
      sha256 "43af24d684534cff1ee2e6a7d52c6c17e8bc2628d9bd91af7b7ad7d9307a6fb7"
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
