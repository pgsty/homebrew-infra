# typed: strict
# frozen_string_literal: true

class Pig < Formula
  desc "PostgreSQL extension package manager and administration CLI"
  homepage "https://pig.pgsty.com"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      # update: darwin_arm64
      url "https://github.com/pgsty/pig/releases/download/v1.14.1/pig-v1.14.1.darwin-arm64.tar.gz"
      sha256 "481ea3f24c20de188fe7fbcd443b0bc442c4192acb788fff62d8d2a41aabc551"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/pig/releases/download/v1.14.1/pig-v1.14.1.darwin-amd64.tar.gz"
      sha256 "55e6b45f7eb60fe0e4ae94ae3bc15cc8e5174b36932a1a0524475fb60b00fd20"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/pig/releases/download/v1.14.1/pig-v1.14.1.linux-arm64.tar.gz"
      sha256 "60fe782f731787f30e1cb2380e49809840d0fe48a2c3a4e84784ab218765c3cd"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/pig/releases/download/v1.14.1/pig-v1.14.1.linux-amd64.tar.gz"
      sha256 "1a74a753cb324e6b32fe6338b7bb51c3a860db31142f1006c646eeda4112f1e0"
    end
  end

  def install
    bin.install "pig"
  end

  test do
    assert_match "pig version #{version}", shell_output("#{bin}/pig version")
    assert_match "PostgreSQL", shell_output("#{bin}/pig --help")
  end
end
