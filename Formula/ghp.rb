class Ghp < Formula
  desc "CWD-aware GitHub dashboard CLI/TUI built with Charm"
  homepage "https://github.com/gcg/ghp"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/ghp/releases/download/v1.0.0/ghp_v1.0.0_darwin_arm64.tar.gz"
      sha256 "c189d7fb04aac215ccf9865e13aa3a8774be301e7deb2c2e28474166a8cb098d"
    else
      url "https://github.com/gcg/ghp/releases/download/v1.0.0/ghp_v1.0.0_darwin_amd64.tar.gz"
      sha256 "536a35f76499c05b1f7b208e83a8f6013748f6cab1d7e36e1fab807310b78bd9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/ghp/releases/download/v1.0.0/ghp_v1.0.0_linux_arm64.tar.gz"
      sha256 "0e6f0d53f72ece5e46874948a41c3097a4262b6c09884782833a2dcd743c10b4"
    else
      url "https://github.com/gcg/ghp/releases/download/v1.0.0/ghp_v1.0.0_linux_amd64.tar.gz"
      sha256 "4175520ee5d8644315e17954cac9940a82d8940de2f0edccb1520c1a8d7ba69d"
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
