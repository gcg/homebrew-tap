class Kubew < Formula
  desc "Terminal pane showing which versions your Kubernetes deployments run"
  homepage "https://github.com/gcg/kubew"
  version "1.0.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gcg/kubew/releases/download/v1.0.0/kubew_v1.0.0_darwin_arm64.tar.gz"
      sha256 "e53afb8f24d9d3c5be8059f0953620b512a9afc93185654352372a38a10bef70"
    else
      url "https://github.com/gcg/kubew/releases/download/v1.0.0/kubew_v1.0.0_darwin_amd64.tar.gz"
      sha256 "c5672785090639c191717685a2c4841eef2318a0984858e6dc748cd2f3088ff8"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/gcg/kubew/releases/download/v1.0.0/kubew_v1.0.0_linux_arm64.tar.gz"
      sha256 "4826f3c6cb54d9dbb963efcbf2b1ac544f17045dbbd87ff0ed0bd1f12e8ce2e8"
    else
      url "https://github.com/gcg/kubew/releases/download/v1.0.0/kubew_v1.0.0_linux_amd64.tar.gz"
      sha256 "902a81ef308ff4e919b326185584ffcd88b034502b40f9ca675213a4af399560"
    end
  end

  def install
    bin.install "kubew"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/kubew --version")
  end
end
