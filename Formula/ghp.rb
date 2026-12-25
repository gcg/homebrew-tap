class Ghp < Formula
  desc "CWD-aware GitHub dashboard CLI/TUI built with Charm"
  homepage "https://github.com/gcg/ghp"
  version "1.0.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/ghp/releases/download/v1.0.5/ghp_v1.0.5_darwin_arm64.tar.gz"
      sha256 "6afbd8305260a73cc16073ee289614fde785d4f6352016f3b52fe6ae47a9b445"
    else
      url "https://github.com/gcg/ghp/releases/download/v1.0.5/ghp_v1.0.5_darwin_amd64.tar.gz"
      sha256 "49bff21fde01aa834fb03b772f78cf181b4332e6aa155889289cca2a85a22d6f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/ghp/releases/download/v1.0.5/ghp_v1.0.5_linux_arm64.tar.gz"
      sha256 "b8c83bedf305abf18de9af6df3143412ae344a4400031932615a73f3af98d059"
    else
      url "https://github.com/gcg/ghp/releases/download/v1.0.5/ghp_v1.0.5_linux_amd64.tar.gz"
      sha256 "50f0329d7e9205076a717674b257800383b83ca5b882b0597422733399b9e2ad"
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
