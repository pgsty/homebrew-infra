# typed: strict
# frozen_string_literal: true

class Mcli < Formula
  desc "Command-line client for Silo and S3-compatible object storage"
  homepage "https://silo.pgsty.com"
  version "2026-12-07T07-00-00Z"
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
      url "https://github.com/pgsty/mc/releases/download/RELEASE.2026-12-07T07-00-00Z/mcli_20261207070000.0.0_darwin_arm64.tar.gz"
      sha256 "467224412cd3fef0a3e3916cbbbb3e22365298fc4a1e0166583ca90842825601"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/mc/releases/download/RELEASE.2026-12-07T07-00-00Z/mcli_20261207070000.0.0_darwin_amd64.tar.gz"
      sha256 "5d4414c8bf36b5eb21ce576e8501a1de23b46f390ad622fc04e922fdf96414d4"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/mc/releases/download/RELEASE.2026-12-07T07-00-00Z/mcli_20261207070000.0.0_linux_arm64.tar.gz"
      sha256 "7caaa43330d92f1e66d05764ef5790b5ce85b47fbde735a5f104a0108c537fd6"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/mc/releases/download/RELEASE.2026-12-07T07-00-00Z/mcli_20261207070000.0.0_linux_amd64.tar.gz"
      sha256 "bf5702a6dd556064dc2f38860df7bb47800a5c989c93e5cc8b9a0f79c5069617"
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
