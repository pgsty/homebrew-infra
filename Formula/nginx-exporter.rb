# typed: strict
# frozen_string_literal: true

class NginxExporter < Formula
  desc "Prometheus exporter for NGINX and NGINX Plus"
  homepage "https://github.com/nginx/nginx-prometheus-exporter"
  license "Apache-2.0"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/nginx/nginx-prometheus-exporter/releases/download/v1.5.4/nginx-prometheus-exporter_1.5.4_darwin_arm64.tar.gz"
      sha256 "32410c9b526b444cfc96527a3c67658060c3b59a654b8c9fa66c5a5f92bddb0b"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/nginx/nginx-prometheus-exporter/releases/download/v1.5.4/nginx-prometheus-exporter_1.5.4_darwin_amd64.tar.gz"
      sha256 "ad6861868e84a7b3b13ebf31e1d3cd527bbe226d9cbb227d6f6a65216547d571"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/nginx/nginx-prometheus-exporter/releases/download/v1.5.4/nginx-prometheus-exporter_1.5.4_linux_arm64.tar.gz"
      sha256 "9a4ca1d0d56ba10eb755916c5fe80bbce26f47912b3f4dfeb5f12016ba792d7c"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/nginx/nginx-prometheus-exporter/releases/download/v1.5.4/nginx-prometheus-exporter_1.5.4_linux_amd64.tar.gz"
      sha256 "93a8b31804cc0c4984d261bfd763765f11bf1651a5c03d3e9b0328228dd4430c"
    end
  end

  def install
    bin.install "nginx-prometheus-exporter" => "nginx_exporter"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nginx_exporter --version 2>&1")
  end
end
