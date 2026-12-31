class Kubew < Formula
  desc "Terminal pane showing which versions your Kubernetes deployments run"
  homepage "https://github.com/gcg/kubew"
  version "1.0.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/kubew/releases/download/v1.0.2/kubew_v1.0.2_darwin_arm64.tar.gz"
      sha256 "cd136b1ec364585bc7a7fcdb6dc34221cbcb710de81e9da01da0ee2e0b97d2d3"
    else
      url "https://github.com/gcg/kubew/releases/download/v1.0.2/kubew_v1.0.2_darwin_amd64.tar.gz"
      sha256 "5846fa4c04daa00c1cf11908c4945bec5dd14fbcc2526a4b6cc2da9688ccc718"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gcg/kubew/releases/download/v1.0.2/kubew_v1.0.2_linux_arm64.tar.gz"
      sha256 "62f6c2aaf1e3019289351abc706b8dd921aff523d44776a92555e467f0dfdebd"
    else
      url "https://github.com/gcg/kubew/releases/download/v1.0.2/kubew_v1.0.2_linux_amd64.tar.gz"
      sha256 "266fd0f74738f8afd94b7d7460047027339cdccc7c3ffaad33099eefeab5529d"
    end
  end

  def install
    bin.install "kubew"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/kubew --version")
  end
end
