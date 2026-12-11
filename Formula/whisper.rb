# SPDX-License-Identifier: MIT
# Copyright (c) 2026 viaGraph B.V. (Whisper Security)
class Whisper < Formula
  desc "Give any agent a routable Whisper IPv6 identity and safe egress"
  homepage "https://whisper.online"
  version "0.278.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.278.1/whisper-darwin-arm64"
      sha256 "2645508ff585cb15a0b3e1cd54d8089f33c5dca40dfd6f0f2b5fdacc00d29360"
    end
    on_intel do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.278.1/whisper-darwin-amd64"
      sha256 "891bf6f4e1cbc085bb4df249cfe51b33d8ca025f93b5c8703df9d48707cf9dfb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.278.1/whisper-linux-arm64"
      sha256 "ef2d8ca4ceb5cacf5bf91b4bd1f4034f1cf344b2800fa1c2f7e8efec8c3b09a2"
    end
    on_intel do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.278.1/whisper-linux-amd64"
      sha256 "c5341e24c4d577ad4e3ff4719c12e3df19a56168eb26dc6176ec7fda92ab4596"
    end
  end

  def install
    bin.install Dir["whisper-*"].first => "whisper"
  end

  test do
    assert_match "whisper version", shell_output("#{bin}/whisper --version")
  end
end
