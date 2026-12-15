class Ghp < Formula
  desc "CWD-aware GitHub dashboard CLI/TUI built with Charm"
  homepage "https://github.com/gcg/ghp"
  version "1.0.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/ghp/releases/download/v1.0.4/ghp_v1.0.4_darwin_arm64.tar.gz"
      sha256 "613e3341e12586646f17fea7a9996a64471f32aab22e3ad2024e053495b60f1d"
    else
      url "https://github.com/gcg/ghp/releases/download/v1.0.4/ghp_v1.0.4_darwin_amd64.tar.gz"
      sha256 "3245618fe38779d23307201fe12ddcb8a289ec8b8c8f5488bb19f7b06e24b651"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/ghp/releases/download/v1.0.4/ghp_v1.0.4_linux_arm64.tar.gz"
      sha256 "0309488c3de2710615ac56d0a16bda127adeb4a2ed9266fa0d6b11f060a9d553"
    else
      url "https://github.com/gcg/ghp/releases/download/v1.0.4/ghp_v1.0.4_linux_amd64.tar.gz"
      sha256 "70546b102a2ae9ebbf5ad7f26ade7d759749f725d9adce487ad96f37a52340cd"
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
