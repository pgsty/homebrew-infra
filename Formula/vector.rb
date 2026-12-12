# typed: strict
# frozen_string_literal: true

class Vector < Formula
  desc "Collect, transform, and route logs, metrics, and traces"
  homepage "https://vector.dev"
  # update: darwin_arm64
  url "https://github.com/vectordotdev/vector/releases/download/v0.63.0/vector-0.63.0-arm64-apple-darwin.tar.gz"
  sha256 "9ee68426941755b74c5033fdad27e87484d0c4da607c5f41b379660fa2e9db1f"
  license "MPL-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/vectordotdev/vector/releases/download/v0.63.0/vector-0.63.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "aec0855c07d594639ffb658640e4ae0efe2fec3dbb9a402c495887f4eab0bd76"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/vectordotdev/vector/releases/download/v0.63.0/vector-0.63.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f69d412daca83eb4bd7bf561c92202b2ddf29123a8766412866a3d3a9a11f2cf"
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
