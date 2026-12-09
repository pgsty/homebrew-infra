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
      url "https://github.com/pgsty/pig/releases/download/v1.12.2/pig-v1.12.2.darwin-arm64.tar.gz"
      sha256 "1639e7052861a5e8de317627639620ab037b5e7f4b061c381ac6c6e6507410b7"
    end
    on_intel do
      # update: darwin_amd64
      url "https://github.com/pgsty/pig/releases/download/v1.12.2/pig-v1.12.2.darwin-amd64.tar.gz"
      sha256 "86b8cb6263a791f07d3e048924873f1770b9a7c65e23ce8f7acf56fe6c99b9db"
    end
  end

  on_linux do
    on_arm do
      # update: linux_arm64
      url "https://github.com/pgsty/pig/releases/download/v1.12.2/pig-v1.12.2.linux-arm64.tar.gz"
      sha256 "a69109e0c2774be82351b6a8e59b5697b3b636a81d050f3174dc4163d977718d"
    end
    on_intel do
      # update: linux_amd64
      url "https://github.com/pgsty/pig/releases/download/v1.12.2/pig-v1.12.2.linux-amd64.tar.gz"
      sha256 "701c452c94339d00f6d2571650b259f8b4f3b0b366556166a2ce779bd036aebe"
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
