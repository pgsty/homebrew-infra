# typed: strict
# frozen_string_literal: true

class Mcli < Formula
  desc "Command-line client for Silo and S3-compatible object storage"
  homepage "https://silo.pgsty.com"
  version "2026-12-26T00-00-00Z"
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
      url "https://github.com/pgsty/mc/releases/download/RELEASE.2026-12-26T00-00-00Z/mcli_20261226000000.0.0_darwin_arm64.tar.gz"
      sha256 "20bfdc929f09e9d919b4d78f35787c9f024b82497b90bc6fcd44f78392dad973"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/mc/releases/download/RELEASE.2026-12-26T00-00-00Z/mcli_20261226000000.0.0_darwin_amd64.tar.gz"
      sha256 "5a6f698db2adc1189dcbe02a2312bbc20144fef5af5b76bfa6847e9379911aab"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/mc/releases/download/RELEASE.2026-12-26T00-00-00Z/mcli_20261226000000.0.0_linux_arm64.tar.gz"
      sha256 "5c14ed877db07aea262128171c359c99b355bf62403ff6ea618db22253028e58"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/mc/releases/download/RELEASE.2026-12-26T00-00-00Z/mcli_20261226000000.0.0_linux_amd64.tar.gz"
      sha256 "872266c00d5d0392846d00bc3508fc57d81e16c5b6bfd97ded2168a0c845275a"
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
