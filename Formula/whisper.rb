# SPDX-License-Identifier: MIT
# Copyright (c) 2026 viaGraph B.V. (Whisper Security)
class Whisper < Formula
  desc "Give any agent a routable Whisper IPv6 identity and safe egress"
  homepage "https://whisper.online"
  version "0.302.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.302.0/whisper-darwin-arm64"
      sha256 "c4fd2c9ad0574f25b7fd1dd7d75b4cd97df560c439ddf8ec0187415a5ebc95d1"
    end
    on_intel do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.302.0/whisper-darwin-amd64"
      sha256 "05fb5a26d02b8e8a553dde6922be41b33b28e1377a74d09b9a7017b390d2d563"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.302.0/whisper-linux-arm64"
      sha256 "01698abb682c107551070f62949314ac09ce95265205a283ad33c8715fe282b2"
    end
    on_intel do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.302.0/whisper-linux-amd64"
      sha256 "d9693086c029a6a4531345b3991736e3cd6838c9e5835191e7292743c65519f7"
    end
  end

  def install
    bin.install Dir["whisper-*"].first => "whisper"
  end

  test do
    assert_match "whisper version", shell_output("#{bin}/whisper --version")
  end
end
