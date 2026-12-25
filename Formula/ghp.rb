class Ghp < Formula
  desc "CWD-aware GitHub dashboard CLI/TUI built with Charm"
  homepage "https://github.com/gcg/ghp"
  version "1.0.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/ghp/releases/download/v1.0.6/ghp_v1.0.6_darwin_arm64.tar.gz"
      sha256 "ad2e384b7681e98cc6275bf95092667d23a541c7349bb32afd169d3b19f76799"
    else
      url "https://github.com/gcg/ghp/releases/download/v1.0.6/ghp_v1.0.6_darwin_amd64.tar.gz"
      sha256 "b6c161f6319601e61f2a0458ebff8bf69cc7396f8b58ee01c448467b6d6d8452"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/ghp/releases/download/v1.0.6/ghp_v1.0.6_linux_arm64.tar.gz"
      sha256 "ffb440e0545e1e7dce10728f857fe3cc2f8c2363c61f6e784b59916cd5a4cd78"
    else
      url "https://github.com/gcg/ghp/releases/download/v1.0.6/ghp_v1.0.6_linux_amd64.tar.gz"
      sha256 "03f528b44ed3e107147660590717d835e74696e72e87e258580ac4b52225dde7"
    end
  end

  depends_on "gh"

  def install
    bin.install "ghp"
    generate_completions_from_executable(bin/"ghp", "completion")
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/ghp --version")
  end
end
