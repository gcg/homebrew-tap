class Ghp < Formula
  desc "CWD-aware GitHub dashboard CLI/TUI built with Charm"
  homepage "https://github.com/gcg/ghp"
  version "0.0.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/ghp/releases/download/v0.0.2/ghp_v0.0.2_darwin_arm64.tar.gz"
      sha256 "6ee2ac1a8cb58dddb1a3239901d1f9b29eddd4c47aa3e3d1baafcd3fd147f923"
    else
      url "https://github.com/gcg/ghp/releases/download/v0.0.2/ghp_v0.0.2_darwin_amd64.tar.gz"
      sha256 "c591fd5fa5773b9458f6201a3d2248d8e7754a1d7e8962a71cd4891f6f474b8c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/ghp/releases/download/v0.0.2/ghp_v0.0.2_linux_arm64.tar.gz"
      sha256 "04155b4fe67d279bc4c7cf1bda2f8f940081e6f28b6993b9821e585a6d02a8f0"
    else
      url "https://github.com/gcg/ghp/releases/download/v0.0.2/ghp_v0.0.2_linux_amd64.tar.gz"
      sha256 "5ddc930dc487df8da8a17a30ae125e9f4e43e0c5ad2371bf83a763a5819d2f9c"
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
