# typed: strict
# frozen_string_literal: true

class NginxExporter < Formula
  desc "Prometheus exporter for NGINX and NGINX Plus"
  homepage "https://github.com/nginx/nginx-prometheus-exporter"
  license "Apache-2.0"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/nginx/nginx-prometheus-exporter/releases/download/v1.5.5/nginx-prometheus-exporter_1.5.5_darwin_arm64.tar.gz"
      sha256 "1d37242bfc920f8ae566a1e432180fec1e2ecf457127d08c41a596d317edddc8"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/nginx/nginx-prometheus-exporter/releases/download/v1.5.5/nginx-prometheus-exporter_1.5.5_darwin_amd64.tar.gz"
      sha256 "69135f791278e6cdf9644f1e05e57b07e8331b65da6f292c81cfa4e263b28a11"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/nginx/nginx-prometheus-exporter/releases/download/v1.5.5/nginx-prometheus-exporter_1.5.5_linux_arm64.tar.gz"
      sha256 "1a73c98df3315cd8a2fe5edd5aac9219f3c15299f0c2b6d45fc5cd4d2932ec9e"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/nginx/nginx-prometheus-exporter/releases/download/v1.5.5/nginx-prometheus-exporter_1.5.5_linux_amd64.tar.gz"
      sha256 "6f16f665692fde27771c13544c04e83ced9532a1c2f024e3fa4c3142d44307e4"
    end
  end

  def install
    bin.install "nginx-prometheus-exporter" => "nginx_exporter"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nginx_exporter --version 2>&1")
  end
end
