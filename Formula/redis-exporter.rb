# typed: strict
# frozen_string_literal: true

class RedisExporter < Formula
  desc "Prometheus exporter for Redis metrics"
  homepage "https://github.com/oliver006/redis_exporter"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      # update: darwin_arm64
      url "https://github.com/oliver006/redis_exporter/releases/download/v1.101.1/redis_exporter-v1.101.1.darwin-arm64.tar.gz"
      sha256 "144d35d22d0437711a7d6b6d9079b773365e9b724ac86876d6bf4452dbfcf47c"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/oliver006/redis_exporter/releases/download/v1.101.1/redis_exporter-v1.101.1.darwin-amd64.tar.gz"
      sha256 "53a214b9eba69b843eeff2a18dc3434eab662e85ca6671939c5abcdf17a41280"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/oliver006/redis_exporter/releases/download/v1.101.1/redis_exporter-v1.101.1.linux-arm64.tar.gz"
      sha256 "ead99f3cf09e37c8e5ac06c8f892a743df224dd87b9de94ea7839b17f744c7dd"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/oliver006/redis_exporter/releases/download/v1.101.1/redis_exporter-v1.101.1.linux-amd64.tar.gz"
      sha256 "929f2319826f3a48e0ac74c77d00e06eab84cb99d2f97cad086bb0d97ec42ccb"
    end
  end

  def install
    bin.install "redis_exporter"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/redis_exporter --version 2>&1")
  end
end
