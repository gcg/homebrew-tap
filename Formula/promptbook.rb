class Promptbook < Formula
  desc "Local, CWD-aware Markdown prompt notebook and todo CLI/TUI for humans and AI agents"
  homepage "https://github.com/gcg/promptbook"
  version "1.1.13"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/promptbook/releases/download/v1.1.13/promptbook_v1.1.13_darwin_arm64.tar.gz"
      sha256 "cf35333dc06afefe5b403b04dc6fa385ab2680e5f9fde79ed7ecfba17bbae9f5"
    else
      url "https://github.com/gcg/promptbook/releases/download/v1.1.13/promptbook_v1.1.13_darwin_amd64.tar.gz"
      sha256 "0e8d4e82aa80f71475312593aaaa3315b022e53a130e553800fd1773e576cf70"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gcg/promptbook/releases/download/v1.1.13/promptbook_v1.1.13_linux_arm64.tar.gz"
      sha256 "66c0e09195b67fffa3b3f3386697c6d36096c7862bedb19c09dd010491fc3364"
    else
      url "https://github.com/gcg/promptbook/releases/download/v1.1.13/promptbook_v1.1.13_linux_amd64.tar.gz"
      sha256 "a9a3d6de10229c4d6dff62ddfde22a5986776b7256a0c8e9a1f1c61407a87293"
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
