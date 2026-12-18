# typed: strict
# frozen_string_literal: true

class Mcli < Formula
  desc "Command-line client for Silo and S3-compatible object storage"
  homepage "https://silo.pgsty.com"
  version "2026-12-16T00-00-00Z"
  license "AGPL-3.0-or-later"

  livecheck do
    url :stable
    regex(/^(?:RELEASE[._-]?)?([\dTZ-]+)$/i)
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      # update: darwin_arm64
      url "https://github.com/pgsty/mc/releases/download/RELEASE.2026-12-16T00-00-00Z/mcli_20261216000000.0.0_darwin_arm64.tar.gz"
      sha256 "62e63eaddf304341e527b2a5e883b7f19fc6e548ab5dc3da6c50e215e0acca23"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/mc/releases/download/RELEASE.2026-12-16T00-00-00Z/mcli_20261216000000.0.0_darwin_amd64.tar.gz"
      sha256 "564653efc4cc8eda6180aa49cd6f72b59da0aad6f1c9cb176420cb572fde94d1"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/mc/releases/download/RELEASE.2026-12-16T00-00-00Z/mcli_20261216000000.0.0_linux_arm64.tar.gz"
      sha256 "213bbae9f492a4987a788aa32ab2eb7f79856c5579569a5559a467920159b2ed"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/mc/releases/download/RELEASE.2026-12-16T00-00-00Z/mcli_20261216000000.0.0_linux_amd64.tar.gz"
      sha256 "9a083bb5a9bd1658b4640f8b4f030654b2eed5332478fca8a4ace08a62ede429"
    end
  end

  def install
    bin.install "mcli"
    doc.install "README.md", "README_ZH.md", "NOTICE", "CREDITS"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcli --version 2>&1")
    system bin/"mcli", "mb", testpath/"bucket"
    assert_path_exists testpath/"bucket"
  end
end
