class Promptbook < Formula
  desc "Local, CWD-aware Markdown prompt notebook and todo CLI/TUI for humans and AI agents"
  homepage "https://github.com/gcg/promptbook"
  version "1.1.7"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/promptbook/releases/download/v1.1.7/promptbook_v1.1.7_darwin_arm64.tar.gz"
      sha256 "88b9656edb83382a1f267ec615aee1b3f7173e551287475ea194e96f51f19c70"
    else
      url "https://github.com/gcg/promptbook/releases/download/v1.1.7/promptbook_v1.1.7_darwin_amd64.tar.gz"
      sha256 "e92385dea8447226cf8179833603f33bbeb39a0a25643d0febb0ade2114fa56f"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gcg/promptbook/releases/download/v1.1.7/promptbook_v1.1.7_linux_arm64.tar.gz"
      sha256 "6e89c51dd7076d38566bf1aefa9039a26dfdc1f47373e45c168c9edd07a6f2b8"
    else
      url "https://github.com/gcg/promptbook/releases/download/v1.1.7/promptbook_v1.1.7_linux_amd64.tar.gz"
      sha256 "4dd18719e07a9e8c2c0f9b84575f4bb976d07a7a24dead1aa5f43cc048f3a1d4"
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
