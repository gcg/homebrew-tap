class Ghp < Formula
  desc "CWD-aware GitHub dashboard CLI/TUI built with Charm"
  homepage "https://github.com/gcg/ghp"
  version "1.0.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/ghp/releases/download/v1.0.2/ghp_v1.0.2_darwin_arm64.tar.gz"
      sha256 "b4ffa4308adb814dfc8ebdc191db6ebc13d886d686d95189e881c02edee19f40"
    else
      url "https://github.com/gcg/ghp/releases/download/v1.0.2/ghp_v1.0.2_darwin_amd64.tar.gz"
      sha256 "d209f7789413d74259cc91eebde4112e5dc319eebcf233de24b653f93d88ce3a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/ghp/releases/download/v1.0.2/ghp_v1.0.2_linux_arm64.tar.gz"
      sha256 "1d3a8b8254d49ab77ed54568515737691e63e5409824b640f231e1b4b35eeb73"
    else
      url "https://github.com/gcg/ghp/releases/download/v1.0.2/ghp_v1.0.2_linux_amd64.tar.gz"
      sha256 "f502b3c8382b30ae89dcdde50448028df8059b0ae8c7a77f4622cc1a0cda29fd"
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
