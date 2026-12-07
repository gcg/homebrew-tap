class Promptbook < Formula
  desc "Local, CWD-aware Markdown prompt notebook and todo CLI/TUI for humans and AI agents"
  homepage "https://github.com/gcg/promptbook"
  version "1.1.9"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/promptbook/releases/download/v1.1.9/promptbook_v1.1.9_darwin_arm64.tar.gz"
      sha256 "1fe995b8b03bf0855e6f9f6031079846f8551edf268b28716e51a5e21fd08ce1"
    else
      url "https://github.com/gcg/promptbook/releases/download/v1.1.9/promptbook_v1.1.9_darwin_amd64.tar.gz"
      sha256 "1525ea0cfcf1f8658482ab9fbcab7f7cdb620f54ea691407601854e50167bef1"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gcg/promptbook/releases/download/v1.1.9/promptbook_v1.1.9_linux_arm64.tar.gz"
      sha256 "3da41758cfea8724964f4601609f55c0689facc1fd99d39df70d9beff8e60d8a"
    else
      url "https://github.com/gcg/promptbook/releases/download/v1.1.9/promptbook_v1.1.9_linux_amd64.tar.gz"
      sha256 "4f2cde4afff6b146e696159f186db7e679a1eab21bf78f86831a49880a81e985"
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
