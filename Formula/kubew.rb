class Kubew < Formula
  desc "Terminal pane showing which versions your Kubernetes deployments run"
  homepage "https://github.com/gcg/kubew"
  version "1.1.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/kubew/releases/download/v1.1.1/kubew_v1.1.1_darwin_arm64.tar.gz"
      sha256 "2764beb061ad763fc853106215cd23c3009e9409f2f1cfe248684b5a0e23e951"
    else
      url "https://github.com/gcg/kubew/releases/download/v1.1.1/kubew_v1.1.1_darwin_amd64.tar.gz"
      sha256 "8d7aa820dc274dc1dd52c23e05dc100a93764092fd35659ce244a0607d0c63ae"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gcg/kubew/releases/download/v1.1.1/kubew_v1.1.1_linux_arm64.tar.gz"
      sha256 "3af30182812a5c4697528845279c1fbee566c41bf8d24505713c1b801b8d4feb"
    else
      url "https://github.com/gcg/kubew/releases/download/v1.1.1/kubew_v1.1.1_linux_amd64.tar.gz"
      sha256 "ebd26e962c83801dac37567854d21964c0240791357a9c6662eb3498991403f9"
    end
  end

  def install
    bin.install "kubew"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/kubew --version")
  end
end
