# SPDX-License-Identifier: MIT
# Copyright (c) 2026 viaGraph B.V. (Whisper Security)
class Whisper < Formula
  desc "Give any agent a routable Whisper IPv6 identity and safe egress"
  homepage "https://whisper.online"
  version "0.277.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.277.2/whisper-darwin-arm64"
      sha256 "8a25077e4bd2c375bb3fcbdedd700f5fd6e9d4094351369e4d722807063fab35"
    end
    on_intel do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.277.2/whisper-darwin-amd64"
      sha256 "a9c392d0f2983201bfd4404bdeed5f5f0e20599233a70ec1fb2f3eb7ce221dc7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.277.2/whisper-linux-arm64"
      sha256 "ecdda8b6e70499595e26ff4d1620025fa6af60cbe470fefd0e1fab69176ff0a2"
    end
    on_intel do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.277.2/whisper-linux-amd64"
      sha256 "38807be6e8ab97665f4af9397273b8b8b9da807d8f5c3fd16ddba5713479d5ac"
    end
  end

  def install
    bin.install Dir["whisper-*"].first => "whisper"
  end

  test do
    assert_match "whisper version", shell_output("#{bin}/whisper --version")
  end
end
