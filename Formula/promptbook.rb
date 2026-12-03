class Promptbook < Formula
  desc "Local, CWD-aware Markdown prompt notebook and todo CLI/TUI for humans and AI agents"
  homepage "https://github.com/gcg/promptbook"
  version "1.1.4"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/promptbook/releases/download/v1.1.4/promptbook_v1.1.4_darwin_arm64.tar.gz"
      sha256 "2f7a7b2de61886a46c16ae1ebd35b72e18cba4ec29edd09197240ced9ace75f4"
    else
      url "https://github.com/gcg/promptbook/releases/download/v1.1.4/promptbook_v1.1.4_darwin_amd64.tar.gz"
      sha256 "e47e1b1f77b72c0e09c8e03cd5932fab34aabedd08609fb4b842a55a88e7d15a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gcg/promptbook/releases/download/v1.1.4/promptbook_v1.1.4_linux_arm64.tar.gz"
      sha256 "42b71d8b44ac20315cde5d625871fb45cc3dd916199fa06076072f3b02ec6096"
    else
      url "https://github.com/gcg/promptbook/releases/download/v1.1.4/promptbook_v1.1.4_linux_amd64.tar.gz"
      sha256 "cd2c9e4ea4789400b4de684cb51a92e8c0ae9686de448e61561d91cd55ea875e"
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
