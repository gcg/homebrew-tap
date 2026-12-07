class Promptbook < Formula
  desc "Local, CWD-aware Markdown prompt notebook and todo CLI/TUI for humans and AI agents"
  homepage "https://github.com/gcg/promptbook"
  version "1.1.5"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/promptbook/releases/download/v1.1.5/promptbook_v1.1.5_darwin_arm64.tar.gz"
      sha256 "b995eef51ba0113ac1340fb72de00008d1b86938dcf507d29752340afda19bb6"
    else
      url "https://github.com/gcg/promptbook/releases/download/v1.1.5/promptbook_v1.1.5_darwin_amd64.tar.gz"
      sha256 "a37c038761b1595c4eca0845ccda4211eedf2774488eea5730b20406f0df1809"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gcg/promptbook/releases/download/v1.1.5/promptbook_v1.1.5_linux_arm64.tar.gz"
      sha256 "c78dbe08b02629bed9846c0711f72798f70b879b24140e251ba9ce14fb88af0f"
    else
      url "https://github.com/gcg/promptbook/releases/download/v1.1.5/promptbook_v1.1.5_linux_amd64.tar.gz"
      sha256 "3b98d016978d2a3679935b93d8fc70ec3978975516d66b0f4a83dad4fb0135ef"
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
