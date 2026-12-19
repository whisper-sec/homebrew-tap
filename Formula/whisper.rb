# SPDX-License-Identifier: MIT
# Copyright (c) 2026 viaGraph B.V. (Whisper Security)
class Whisper < Formula
  desc "Give any agent a routable Whisper IPv6 identity and safe egress"
  homepage "https://whisper.online"
  version "0.292.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.292.1/whisper-darwin-arm64"
      sha256 "4ffb3b36a08b3562889ee5f481a763443eec2f62ab8be5b0f84c80470df5378e"
    end
    on_intel do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.292.1/whisper-darwin-amd64"
      sha256 "7a14f1c98f4bfd7d479d4b9e0a178daf8efa7baa1ec148fa35ab1761d873f74c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.292.1/whisper-linux-arm64"
      sha256 "bf3c4794979ca8b47be7029fa56deb7791ca5394ad8368b23d3f840fe5bd9bd9"
    end
    on_intel do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.292.1/whisper-linux-amd64"
      sha256 "6d96d43c225fb0d7d29548fa22f58c15dd872e87ab0a3130c9b07d8548281272"
    end
  end

  def install
    bin.install Dir["whisper-*"].first => "whisper"
  end

  test do
    assert_match "whisper version", shell_output("#{bin}/whisper --version")
  end
end
