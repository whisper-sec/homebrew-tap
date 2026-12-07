# SPDX-License-Identifier: MIT
# Copyright (c) 2026 viaGraph B.V. (Whisper Security)
class Whisper < Formula
  desc "Give any agent a routable Whisper IPv6 identity and safe egress"
  homepage "https://whisper.online"
  version "0.276.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.276.5/whisper-darwin-arm64"
      sha256 "d738dea7dcb540207357ffb4c8486d4541f0ad2f71880ef0abf6ee91b5a1a7ac"
    end
    on_intel do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.276.5/whisper-darwin-amd64"
      sha256 "d0e3ca981fd3df509ea2d61b0b3bee0d370e8e7f7e1819bce94fa1e549a25c0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.276.5/whisper-linux-arm64"
      sha256 "0cef2275b8ab6ac63edfcab1fdb661631edebd48df819ef32994e8a29582d932"
    end
    on_intel do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.276.5/whisper-linux-amd64"
      sha256 "5ab7c78e61236bdbf63b44589c1c3f85933a0e1506eb98cd51f7de8c1e3ff579"
    end
  end

  def install
    bin.install Dir["whisper-*"].first => "whisper"
  end

  test do
    assert_match "whisper version", shell_output("#{bin}/whisper --version")
  end
end
