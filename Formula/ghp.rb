class Ghp < Formula
  desc "CWD-aware GitHub dashboard CLI/TUI built with Charm"
  homepage "https://github.com/gcg/ghp"
  version "0.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/ghp/releases/download/v0.0.1/ghp_v0.0.1_darwin_arm64.tar.gz"
      sha256 "49585c05dea8962cade2a55db1023bdada4d7b3f23a683e05d52ed6b5c5a793e"
    else
      url "https://github.com/gcg/ghp/releases/download/v0.0.1/ghp_v0.0.1_darwin_amd64.tar.gz"
      sha256 "54b9c5eeecfacc05b8e9eb81296d557580e1e050db10e4aa718dcdf24aa9ddd3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/ghp/releases/download/v0.0.1/ghp_v0.0.1_linux_arm64.tar.gz"
      sha256 "447368ec6a3951acf48de33eb73f1cccd469d742a5965bc52799e0a263467f87"
    else
      url "https://github.com/gcg/ghp/releases/download/v0.0.1/ghp_v0.0.1_linux_amd64.tar.gz"
      sha256 "3fbfa05490ca94ddc5621c2b28cb6af93fd7e3cf26f03b3920a3e79f1b1a3528"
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
