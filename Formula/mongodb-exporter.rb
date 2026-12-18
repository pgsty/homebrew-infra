# typed: strict
# frozen_string_literal: true

class MongodbExporter < Formula
  desc "Prometheus exporter for MongoDB metrics"
  homepage "https://github.com/percona/mongodb_exporter"
  license "Apache-2.0"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/percona/mongodb_exporter/releases/download/v0.56.0/mongodb_exporter-0.56.0.darwin-arm64.tar.gz"
      sha256 "a052998ca7380eeae0eb1ea810e28df60e707498b652bfe89e184233c8e09c46"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/percona/mongodb_exporter/releases/download/v0.56.0/mongodb_exporter-0.56.0.darwin-amd64.tar.gz"
      sha256 "9adaf0d8a5c7feb2615a4cfd2606d89fc1509c156f6e0ba8d81d2f62fabc113b"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/percona/mongodb_exporter/releases/download/v0.56.0/mongodb_exporter-0.56.0.linux-arm64.tar.gz"
      sha256 "e92a092ddf7fca852d23f3604ab0876ce97e855e0d35c1866fc757fca152b069"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/percona/mongodb_exporter/releases/download/v0.56.0/mongodb_exporter-0.56.0.linux-amd64.tar.gz"
      sha256 "f7d69436ce9170b30a1d2699ac1bf472bb38fbdbaad293fe1c3c4dc36db20155"
    end
  end

  def install
    bin.install "mongodb_exporter"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mongodb_exporter --version 2>&1")
  end
end
