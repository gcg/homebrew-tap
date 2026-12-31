class Kubew < Formula
  desc "Terminal pane showing which versions your Kubernetes deployments run"
  homepage "https://github.com/gcg/kubew"
  version "1.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/kubew/releases/download/v1.1.0/kubew_v1.1.0_darwin_arm64.tar.gz"
      sha256 "7e47a4b48d986432e297bd8cef32e3ca016d93d0cf820d4ae83c97584e00db2e"
    else
      url "https://github.com/gcg/kubew/releases/download/v1.1.0/kubew_v1.1.0_darwin_amd64.tar.gz"
      sha256 "a32e9aa0fae05d848c4ee7d367bd8d093a96dfebb432652d1dfd34b6cb683652"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gcg/kubew/releases/download/v1.1.0/kubew_v1.1.0_linux_arm64.tar.gz"
      sha256 "c6ff7210fe745d7defd4d20faa9d209a75db8132e29c127ed8553012465bf51e"
    else
      url "https://github.com/gcg/kubew/releases/download/v1.1.0/kubew_v1.1.0_linux_amd64.tar.gz"
      sha256 "a136639d11f2b9e63c8798b5f64f3c55a0dc04822db8e59caf42c6383cd7a81c"
    end
  end

  def install
    bin.install "kubew"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/kubew --version")
  end
end
