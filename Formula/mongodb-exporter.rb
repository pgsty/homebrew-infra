# typed: strict
# frozen_string_literal: true

class MongodbExporter < Formula
  desc "Prometheus exporter for MongoDB metrics"
  homepage "https://github.com/percona/mongodb_exporter"
  license "Apache-2.0"

  on_macos do
    on_arm do
      # update: darwin_arm64
      url "https://github.com/percona/mongodb_exporter/releases/download/v0.55.0/mongodb_exporter-0.55.0.darwin-arm64.tar.gz"
      sha256 "4dd88ea52bbdc471ae091c836cad908344b36812369e8bc7bf875f51fdcae7e7"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/percona/mongodb_exporter/releases/download/v0.55.0/mongodb_exporter-0.55.0.darwin-amd64.tar.gz"
      sha256 "88fd5d4844cee5213246121b4c453930526b9cfd85a264b3f3d1a8e1ec989e8a"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/percona/mongodb_exporter/releases/download/v0.55.0/mongodb_exporter-0.55.0.linux-arm64.tar.gz"
      sha256 "1dcdb21af6c964253ad08f01a686fa93ac9417f59d2fa0de75b8117c979b93f3"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/percona/mongodb_exporter/releases/download/v0.55.0/mongodb_exporter-0.55.0.linux-amd64.tar.gz"
      sha256 "82c6b65725495c28893f2df32e85ad99e9060b4abad283f35c16fa2f31a9dcd8"
    end
  end

  def install
    bin.install "mongodb_exporter"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mongodb_exporter --version 2>&1")
  end
end
