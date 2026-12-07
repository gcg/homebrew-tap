class Promptbook < Formula
  desc "Local, CWD-aware Markdown prompt notebook and todo CLI/TUI for humans and AI agents"
  homepage "https://github.com/gcg/promptbook"
  version "1.1.8"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/promptbook/releases/download/v1.1.8/promptbook_v1.1.8_darwin_arm64.tar.gz"
      sha256 "c7b3aaab9a9b665c023ca9f0b5dbf75e5da6cb5d15381eae48b04ae31e18081f"
    else
      url "https://github.com/gcg/promptbook/releases/download/v1.1.8/promptbook_v1.1.8_darwin_amd64.tar.gz"
      sha256 "98ae1ae4189715416892720f4fa10398289eae9977d68e5943eb254769ec0e02"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gcg/promptbook/releases/download/v1.1.8/promptbook_v1.1.8_linux_arm64.tar.gz"
      sha256 "9968a952da1b19af5dbb858a773bf363eb1500f468385290b61c36f1cf11d4f4"
    else
      url "https://github.com/gcg/promptbook/releases/download/v1.1.8/promptbook_v1.1.8_linux_amd64.tar.gz"
      sha256 "b83924c700312cb611cc033cc5df4de0320c00558476234c8c3812837811ed38"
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
