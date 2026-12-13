class Ghp < Formula
  desc "CWD-aware GitHub dashboard CLI/TUI built with Charm"
  homepage "https://github.com/gcg/ghp"
  version "1.0.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/ghp/releases/download/v1.0.3/ghp_v1.0.3_darwin_arm64.tar.gz"
      sha256 "2c40c61c59cb8c93d875bb75e4a6a7e7cabb1a1efa4b9bb1d49b94e374cda21c"
    else
      url "https://github.com/gcg/ghp/releases/download/v1.0.3/ghp_v1.0.3_darwin_amd64.tar.gz"
      sha256 "f396bbf3d212316c28a27806aa4b56bfcac45746d035262c1ab21a3748365394"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/ghp/releases/download/v1.0.3/ghp_v1.0.3_linux_arm64.tar.gz"
      sha256 "c2f1955b8b86b786f461503833cad1a6b147f9bbf49dea0be5ce330fd0530f9a"
    else
      url "https://github.com/gcg/ghp/releases/download/v1.0.3/ghp_v1.0.3_linux_amd64.tar.gz"
      sha256 "513e54c8b60fdfecdac640c28049daed364faf228c5974573f41f5ea48b8079e"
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
