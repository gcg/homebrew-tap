class Promptbook < Formula
  desc "Local, CWD-aware Markdown prompt notebook and todo CLI/TUI for humans and AI agents"
  homepage "https://github.com/gcg/promptbook"
  version "1.1.6"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/promptbook/releases/download/v1.1.6/promptbook_v1.1.6_darwin_arm64.tar.gz"
      sha256 "5824e5470afa81ef2f5d3b82a15709a08cc05b29145d617bb14d820d4f20388b"
    else
      url "https://github.com/gcg/promptbook/releases/download/v1.1.6/promptbook_v1.1.6_darwin_amd64.tar.gz"
      sha256 "ffdcc65ac216d1503e24d1bfde59f82c19b0eac45f80b993307ebecc98e3770f"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gcg/promptbook/releases/download/v1.1.6/promptbook_v1.1.6_linux_arm64.tar.gz"
      sha256 "a9b33e38449d7a081bfd7686df6ce9bb1c1b35a35f57c975f0d944a9e7016a7a"
    else
      url "https://github.com/gcg/promptbook/releases/download/v1.1.6/promptbook_v1.1.6_linux_amd64.tar.gz"
      sha256 "c2b5f4efe090b3f910e59af6abc21c71c54b84770707405ab2e0922c3c55099b"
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
