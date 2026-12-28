# SPDX-License-Identifier: MIT
# Copyright (c) 2026 viaGraph B.V. (Whisper Security)
class Whisper < Formula
  desc "Give any agent a routable Whisper IPv6 identity and safe egress"
  homepage "https://whisper.online"
  version "0.307.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.307.0/whisper-darwin-arm64"
      sha256 "42118a6844fd2005dc6de29f4ba23850001aa0578a4ce81aa24ec1a38ef360be"
    end
    on_intel do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.307.0/whisper-darwin-amd64"
      sha256 "e67e58ab078dac211e1e62693dd5331473942a6df44573b095594adf11413d95"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.307.0/whisper-linux-arm64"
      sha256 "ad3d04db68e4fe75fba59ca05a92b362ed5b02412891c480d856895b369d0de0"
    end
    on_intel do
      url "https://github.com/whisper-sec/whisper-cli/releases/download/v0.307.0/whisper-linux-amd64"
      sha256 "6490568efb5b60ab220a34fae8c3273719257a507dc98897e248e2d074a8f2b0"
    end
  end

  def install
    bin.install Dir["whisper-*"].first => "whisper"
  end

  test do
    assert_match "whisper version", shell_output("#{bin}/whisper --version")
  end
end
