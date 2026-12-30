class Promptbook < Formula
  desc "Local, CWD-aware Markdown prompt notebook and todo CLI/TUI for humans and AI agents"
  homepage "https://github.com/gcg/promptbook"
  version "1.1.12"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/promptbook/releases/download/v1.1.12/promptbook_v1.1.12_darwin_arm64.tar.gz"
      sha256 "6c2aa58462038150871fe451f4ed36a15c52f965bb18c2ef0a6e172f9760563f"
    else
      url "https://github.com/gcg/promptbook/releases/download/v1.1.12/promptbook_v1.1.12_darwin_amd64.tar.gz"
      sha256 "201361a7395eea770329da1b9929b8731299eec1cdc3ab26e6046c11e50b1d42"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gcg/promptbook/releases/download/v1.1.12/promptbook_v1.1.12_linux_arm64.tar.gz"
      sha256 "204e1821811cd5113403882c2bee0fefa354efec26f5fcd6248f18b129550ff2"
    else
      url "https://github.com/gcg/promptbook/releases/download/v1.1.12/promptbook_v1.1.12_linux_amd64.tar.gz"
      sha256 "9be08a80ce03e4cae6e5d67547c0a20f25d00a5e271297087ca9951ea270ba46"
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
