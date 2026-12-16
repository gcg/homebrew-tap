class Promptbook < Formula
  desc "Local, CWD-aware Markdown prompt notebook and todo CLI/TUI for humans and AI agents"
  homepage "https://github.com/gcg/promptbook"
  version "1.1.11"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/promptbook/releases/download/v1.1.11/promptbook_v1.1.11_darwin_arm64.tar.gz"
      sha256 "c8cda82a2f3ac5b6b960964867f6201d426334e2ead6c917107675f674364222"
    else
      url "https://github.com/gcg/promptbook/releases/download/v1.1.11/promptbook_v1.1.11_darwin_amd64.tar.gz"
      sha256 "05b6fa48a2f5191c2ca45ec83122c338ba8d1701b0385b8f1401567c01bc5629"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gcg/promptbook/releases/download/v1.1.11/promptbook_v1.1.11_linux_arm64.tar.gz"
      sha256 "0f8db010a08810a6be9eacf66d74970f9296a59d1847a068a21a74304685ae6c"
    else
      url "https://github.com/gcg/promptbook/releases/download/v1.1.11/promptbook_v1.1.11_linux_amd64.tar.gz"
      sha256 "49212ecb1a2f369edf5b4f2e75606a0d53a7f2e5f92b2d6c91c849d5cfc5503a"
    end
  end

  def install
    bin.install "promptbook"
    generate_completions_from_executable(bin/"promptbook", "completion")
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/promptbook --version")
  end
end
