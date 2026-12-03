class Promptbook < Formula
  desc "Local, CWD-aware Markdown prompt notebook and todo CLI/TUI for humans and AI agents"
  homepage "https://github.com/gcg/promptbook"
  version "1.1.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/promptbook/releases/download/v1.1.2/promptbook_v1.1.2_darwin_arm64.tar.gz"
      sha256 "6e6ee9a460be7e11d608b85608ce31021f7a3fff38016fe454d2753d817638dd"
    else
      url "https://github.com/gcg/promptbook/releases/download/v1.1.2/promptbook_v1.1.2_darwin_amd64.tar.gz"
      sha256 "2ef4582c079109679d26fbece39c3eb868f9224dfcd5486ad90684c2586503ba"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gcg/promptbook/releases/download/v1.1.2/promptbook_v1.1.2_linux_arm64.tar.gz"
      sha256 "c80b46266b98012ea8c8025b4e2357de687b5b0f4a3de4afd64c750967e7cce0"
    else
      url "https://github.com/gcg/promptbook/releases/download/v1.1.2/promptbook_v1.1.2_linux_amd64.tar.gz"
      sha256 "884f2a4ec5b43751617015f50dfeeed02e44c8e4313140dc70339e5bf9738025"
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
