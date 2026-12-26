# SPDX-License-Identifier: MIT
# Copyright (c) 2026 viaGraph B.V. (Whisper Security)
class Whisper < Formula
  desc "Give any agent a routable Whisper IPv6 identity and safe egress"
  homepage "https://whisper.online"
  version "0.301.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.301.0/whisper-darwin-arm64"
      sha256 "0b538f084789183ef4422598b5e25a4ac3066686d4428310f7e30842666b9ffa"
    end
    on_intel do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.301.0/whisper-darwin-amd64"
      sha256 "ed275e98555fa5710107e6dba5131dfc1cd849a28838abf63b34dcf25b53de5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.301.0/whisper-linux-arm64"
      sha256 "3ecec127aa29a32ef7f1b86ccfcf9ccf78685a54ba27f3f916ed557d44e4fc06"
    end
    on_intel do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.301.0/whisper-linux-amd64"
      sha256 "2aa58a91657360ea3728f123e4035836ddef0a5a76b81765b95cbda21dee5a5e"
    end
  end

  def install
    bin.install Dir["whisper-*"].first => "whisper"
  end

  test do
    assert_match "whisper version", shell_output("#{bin}/whisper --version")
  end
end
