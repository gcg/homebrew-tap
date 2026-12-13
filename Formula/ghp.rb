class Ghp < Formula
  desc "CWD-aware GitHub dashboard CLI/TUI built with Charm"
  homepage "https://github.com/gcg/ghp"
  version "1.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/ghp/releases/download/v1.0.1/ghp_v1.0.1_darwin_arm64.tar.gz"
      sha256 "020eeb38110f5f8004d0fe9b19544a7ef59a9c74faf5d15e5044e464b152cf7c"
    else
      url "https://github.com/gcg/ghp/releases/download/v1.0.1/ghp_v1.0.1_darwin_amd64.tar.gz"
      sha256 "802cf20e69bcca17b866ec92b2753571ac3dfd3c692a0fdb4897f4ebf384625f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/ghp/releases/download/v1.0.1/ghp_v1.0.1_linux_arm64.tar.gz"
      sha256 "3dfbf41bdb204e8671c4c2a5e13649b101be45bad637bfe051a32e56f4e567ad"
    else
      url "https://github.com/gcg/ghp/releases/download/v1.0.1/ghp_v1.0.1_linux_amd64.tar.gz"
      sha256 "1cc9e49da4c206d6fb1e5cf47995c6d00b5f89c1faf966a73ed46e62d0f52a6a"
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
