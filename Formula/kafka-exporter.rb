# typed: strict
# frozen_string_literal: true

class KafkaExporter < Formula
  desc "Prometheus exporter for Kafka metrics"
  homepage "https://github.com/danielqsj/kafka_exporter"
  license "Apache-2.0"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/danielqsj/kafka_exporter/releases/download/v1.12.0/kafka_exporter-1.12.0.darwin-arm64.tar.gz"
      sha256 "c7abaeaac57d46970d05bb3cb94e2e073564265c768888c19bf10c324d649526"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/danielqsj/kafka_exporter/releases/download/v1.12.0/kafka_exporter-1.12.0.darwin-amd64.tar.gz"
      sha256 "a6d5300613debe32a6a4febbfce9b1017ddb90ffee0488fa0e55d18c11b31206"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/danielqsj/kafka_exporter/releases/download/v1.12.0/kafka_exporter-1.12.0.linux-arm64.tar.gz"
      sha256 "7607a7a4c7280e86d380858f4158e24777d56707981cb677fc28ac5d8620d864"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/danielqsj/kafka_exporter/releases/download/v1.12.0/kafka_exporter-1.12.0.linux-amd64.tar.gz"
      sha256 "4993aeeeec4626b8460621d32b221d7d5247c570f1943ebb1e66dcb90645dff7"
    end
  end

  def install
    bin.install "kafka_exporter"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kafka_exporter --version 2>&1")
  end
end
