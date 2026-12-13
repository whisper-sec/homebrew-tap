# SPDX-License-Identifier: MIT
# Copyright (c) 2026 viaGraph B.V. (Whisper Security)
class Whisper < Formula
  desc "Give any agent a routable Whisper IPv6 identity and safe egress"
  homepage "https://whisper.online"
  version "0.281.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.281.0/whisper-darwin-arm64"
      sha256 "ccf6a0abf45b69052d71cfff0b8c1a1a99ba4c0ff6f24697976ab3c95f8c8e5b"
    end
    on_intel do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.281.0/whisper-darwin-amd64"
      sha256 "fd94cdba737ffb68fb5704da6c6fe988f063b9649d05a446e63d2210cab01fb0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.281.0/whisper-linux-arm64"
      sha256 "488daa277fa32033d9f7757baa8047e8b6c08e46464c9240653a64337d4d5fa7"
    end
    on_intel do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.281.0/whisper-linux-amd64"
      sha256 "6e4c54569c365cf5338030d56012c8efc3cd0bef54704bf3cf4e959147d3daf9"
    end
  end

  def install
    bin.install Dir["whisper-*"].first => "whisper"
  end

  test do
    assert_match "whisper version", shell_output("#{bin}/whisper --version")
  end
end
