# typed: strict
# frozen_string_literal: true

class Vector < Formula
  desc "Collect, transform, and route logs, metrics, and traces"
  homepage "https://vector.dev"
  # update: darwin_arm64
  url "https://github.com/vectordotdev/vector/releases/download/v0.64.0/vector-0.64.0-arm64-apple-darwin.tar.gz"
  sha256 "2a17942206bbcf349865a92fe89765eaf2db1c106058d9b46754e23c0e74d68a"
  license "MPL-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/vectordotdev/vector/releases/download/v0.64.0/vector-0.64.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3be6f8185d735d74013403620b11c8abc1af2fa7c7ebf0da4081dc2438922982"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/vectordotdev/vector/releases/download/v0.64.0/vector-0.64.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1f686cb0a3765cf1603e6520805b8101760307a21d0fe5acc503777e8fda57a3"
    end
  end

  def install
    bin.install "bin/vector"
    (etc/"vector").install "config/vector.yaml"
    pkgshare.install "config/examples"
  end

  test do
    assert_match "vector #{version}", shell_output("#{bin}/vector --version")
    (testpath/"test.yaml").write <<~YAML
      sources:
        input:
          type: stdin
      sinks:
        output:
          type: console
          inputs: [input]
          encoding:
            codec: text
    YAML
    system bin/"vector", "validate", "--no-environment", testpath/"test.yaml"
  end
end
