# typed: strict
# frozen_string_literal: true

class BlackboxExporter < Formula
  desc "Prometheus exporter for HTTP, DNS, TCP, ICMP, and gRPC probes"
  homepage "https://github.com/prometheus/blackbox_exporter"
  license "Apache-2.0"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/prometheus/blackbox_exporter/releases/download/v0.30.0/blackbox_exporter-0.30.0.darwin-arm64.tar.gz"
      sha256 "cd41337117970f7a914e6298ca8602f7723ef4beaf4ddd5859023f34eeae4897"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/prometheus/blackbox_exporter/releases/download/v0.30.0/blackbox_exporter-0.30.0.darwin-amd64.tar.gz"
      sha256 "6d94e10c1351f51d488df6e8f3b313ba6d3c130ebb4e9c2ba249ddffe5de1463"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/prometheus/blackbox_exporter/releases/download/v0.30.0/blackbox_exporter-0.30.0.linux-arm64.tar.gz"
      sha256 "ce1ded666c258996aa6370aa30425206d1bac49ee8da9d3b93f80f21a60b2311"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/prometheus/blackbox_exporter/releases/download/v0.30.0/blackbox_exporter-0.30.0.linux-amd64.tar.gz"
      sha256 "91a606bba48670aa51ec451180758c9ceaf64beacfc4fc7b717b74a25338845c"
    end
  end

  def install
    bin.install "blackbox_exporter"
    etc.install "blackbox.yml"
    doc.install "NOTICE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blackbox_exporter --version 2>&1")
  end
end
