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
      url "https://github.com/oliver006/redis_exporter/releases/download/v1.100.0/redis_exporter-v1.100.0.darwin-arm64.tar.gz"
      sha256 "e15684c1baee50e499aafc7f034ef453ee2f8543f23dd7fece0cede32345f8fb"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/oliver006/redis_exporter/releases/download/v1.100.0/redis_exporter-v1.100.0.darwin-amd64.tar.gz"
      sha256 "ea905565a235c27d37d9fbec989880b9dbe9ee797481774b078e550bb90b5604"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/oliver006/redis_exporter/releases/download/v1.100.0/redis_exporter-v1.100.0.linux-arm64.tar.gz"
      sha256 "bb7287fae0d49ed5bded8df77f26aee7caf4fa9b0f391774c0a418c22c2744aa"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/oliver006/redis_exporter/releases/download/v1.100.0/redis_exporter-v1.100.0.linux-amd64.tar.gz"
      sha256 "bae390cfbc09b83c739a2d440a3cd73dd2be7c437bc0e9ecf39d599d7e043047"
    end
  end

  def install
    bin.install "redis_exporter"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/redis_exporter --version 2>&1")
  end
end
