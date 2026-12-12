# typed: strict
# frozen_string_literal: true

class VipManager < Formula
  desc "Manage a virtual IP using leader state from etcd, Consul, or Patroni"
  homepage "https://github.com/cybertec-postgresql/vip-manager"
  # update: linux_amd64
  url "https://github.com/cybertec-postgresql/vip-manager/releases/download/v5.1.0/vip-manager_5.1.0_Linux_x86_64.tar.gz"
  sha256 "fbdd4f846cf5e6f58d36802cad1527e7bc1e76b49a48bad585f35e19d209dd0e"
  license "BSD-2-Clause"

  depends_on :linux

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/cybertec-postgresql/vip-manager/releases/download/v5.1.0/vip-manager_5.1.0_Linux_arm64.tar.gz"
      sha256 "1a68ed7f548af550f5ef440aa407cf9da70ebf770fb85159dbe4c4d66167331b"
    end
  end

  def install
    bin.install "vip-manager"
    doc.install "README.md"
  end

  def caveats
    <<~EOS
      Configure the virtual IP, interface and leader check before starting vip-manager.
      Managing an address on a local interface requires network administration privileges.
      See #{doc}/README.md for configuration options.
    EOS
  end

  test do
    assert_match "version: #{version}", shell_output("#{bin}/vip-manager --version 2>&1")
    assert_match "--dcs-type", shell_output("#{bin}/vip-manager --help 2>&1")
  end
end
