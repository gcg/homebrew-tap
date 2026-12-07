class Promptbook < Formula
  desc "Local, CWD-aware Markdown prompt notebook and todo CLI/TUI for humans and AI agents"
  homepage "https://github.com/gcg/promptbook"
  version "1.1.10"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/promptbook/releases/download/v1.1.10/promptbook_v1.1.10_darwin_arm64.tar.gz"
      sha256 "de638f4949e3b85c0a8bcf708984d21c1883064ed04ad3ee96b4ea37c25fc8bc"
    else
      url "https://github.com/gcg/promptbook/releases/download/v1.1.10/promptbook_v1.1.10_darwin_amd64.tar.gz"
      sha256 "e8f50cb5544d31237cb7bab417570a233c142925d84ef0e82be630497083dd78"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gcg/promptbook/releases/download/v1.1.10/promptbook_v1.1.10_linux_arm64.tar.gz"
      sha256 "4ed527c8a6a46e7aa34e0c08c80d56c288fe0bdb3b70723ab510a7c22ca7ef75"
    else
      url "https://github.com/gcg/promptbook/releases/download/v1.1.10/promptbook_v1.1.10_linux_amd64.tar.gz"
      sha256 "88ceb95bdce05e10fd07a24f7ee44afac60a83165aa719966310dad54073059e"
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
