# SPDX-License-Identifier: MIT
# Copyright (c) 2026 viaGraph B.V. (Whisper Security)
class Whisper < Formula
  desc "Give any agent a routable Whisper IPv6 identity and safe egress"
  homepage "https://whisper.online"
  version "0.303.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.303.1/whisper-darwin-arm64"
      sha256 "1bfd9973ceddf87ddefc5ddd358de16299463f61e1ebaf003cd11b13b7712fe2"
    end
    on_intel do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.303.1/whisper-darwin-amd64"
      sha256 "639176580cfa28229c1d8729ce35a645dc6dc35c09b7857eefdf083c165175cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.303.1/whisper-linux-arm64"
      sha256 "666490464d307170bf05d41f2ffa9571816d4a715fc2803fc277b91b91f18b10"
    end
    on_intel do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.303.1/whisper-linux-amd64"
      sha256 "90f335d76ced71458665d17a8a9700c92aec1559f426edf70d74765cd32c9d26"
    end
  end

  def install
    bin.install Dir["whisper-*"].first => "whisper"
  end

  test do
    assert_match "whisper version", shell_output("#{bin}/whisper --version")
  end
end
