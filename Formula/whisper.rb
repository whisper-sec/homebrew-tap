# SPDX-License-Identifier: MIT
# Copyright (c) 2026 viaGraph B.V. (Whisper Security)
class Whisper < Formula
  desc "Give any agent a routable Whisper IPv6 identity and safe egress"
  homepage "https://whisper.online"
  version "0.283.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.283.0/whisper-darwin-arm64"
      sha256 "b733498ed42f320bf82c37e722c132ce720f0ff1e357972de12f3b4b7dfa9fe0"
    end
    on_intel do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.283.0/whisper-darwin-amd64"
      sha256 "f68af41b61d35e791fbd5f790435ac00d7e07a65fc53a4272c18098a4bc74a7f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.283.0/whisper-linux-arm64"
      sha256 "d760095ef9653e09149e47c4f73acfbdb7da050043aba4565f460d504b44e574"
    end
    on_intel do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.283.0/whisper-linux-amd64"
      sha256 "1ac63b43e80aa08f7adcad6a54f7102d1675b3ee2aec9a1dcbad1b42587d5b1e"
    end
  end

  def install
    bin.install Dir["whisper-*"].first => "whisper"
  end

  test do
    assert_match "whisper version", shell_output("#{bin}/whisper --version")
  end
end
