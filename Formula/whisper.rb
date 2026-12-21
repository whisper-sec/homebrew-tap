# SPDX-License-Identifier: MIT
# Copyright (c) 2026 viaGraph B.V. (Whisper Security)
class Whisper < Formula
  desc "Give any agent a routable Whisper IPv6 identity and safe egress"
  homepage "https://whisper.online"
  version "0.294.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.294.0/whisper-darwin-arm64"
      sha256 "416c4130b0bed1cc227993ac52d52afe4330db1d36093a035ad1e82e67e7006a"
    end
    on_intel do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.294.0/whisper-darwin-amd64"
      sha256 "d5bac09a7d5871a5ffcb55c2477c3605019089ed49c506e1fa2b2625a1b275fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.294.0/whisper-linux-arm64"
      sha256 "a9d4da4d6b226b9e6de6331a3c50591b6b6f7861f2589b4d360e7f7fa5104206"
    end
    on_intel do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.294.0/whisper-linux-amd64"
      sha256 "f8d9c4f98f61d6d5e574126daa22ce53a557729ec43a128f4a4f05fd807566f0"
    end
  end

  def install
    bin.install Dir["whisper-*"].first => "whisper"
  end

  test do
    assert_match "whisper version", shell_output("#{bin}/whisper --version")
  end
end
