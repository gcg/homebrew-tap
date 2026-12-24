class Kubew < Formula
  desc "Terminal pane showing which versions your Kubernetes deployments run"
  homepage "https://github.com/gcg/kubew"
  version "1.0.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/kubew/releases/download/v1.0.1/kubew_v1.0.1_darwin_arm64.tar.gz"
      sha256 "a3c52c0b910e5acdc216527f683a070e733aba6c34d373fb79149eb4fae5a44a"
    else
      url "https://github.com/gcg/kubew/releases/download/v1.0.1/kubew_v1.0.1_darwin_amd64.tar.gz"
      sha256 "d602161684c520a8f363faa4fd7d9cbd090300ee16d461e85939c9357e090305"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gcg/kubew/releases/download/v1.0.1/kubew_v1.0.1_linux_arm64.tar.gz"
      sha256 "b1277a2af3f5a72cfd8eb1bb2d362a091759d8531916e0fae6f584ed47f0f9f2"
    else
      url "https://github.com/gcg/kubew/releases/download/v1.0.1/kubew_v1.0.1_linux_amd64.tar.gz"
      sha256 "252d747ded02f8219a1df6a57ea00f7c6595ac16973ddf8e98373edb2ca36fc1"
    end
  end

  def install
    bin.install "kubew"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/kubew --version")
  end
end
