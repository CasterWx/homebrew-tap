class Agenthelm < Formula
  desc "Zero-cloud E2EE (Noise_XX) workstation bridge for AgentHelm iOS"
  homepage "https://github.com/CasterWx/agenthelm-bridge"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/CasterWx/agenthelm-bridge/releases/download/v0.4.0/agenthelm_0.4.0_darwin_arm64.tar.gz"
      sha256 "4f766a99fdabf1fa0a189fecdf80f6c2b40712759d0aaf0d233bcd55386ace63"
    else
      url "https://github.com/CasterWx/agenthelm-bridge/releases/download/v0.4.0/agenthelm_0.4.0_darwin_amd64.tar.gz"
      sha256 "19dd973db4e277e3da3a4df3ebbd19ff5d2e66ec6d5713a86f91f2165fb76535"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CasterWx/agenthelm-bridge/releases/download/v0.4.0/agenthelm_0.4.0_linux_arm64.tar.gz"
      sha256 "7e19ac4a43d3a78aca75a344ba50364a51704c4ef2176bc04694bb06a1cea427"
    else
      url "https://github.com/CasterWx/agenthelm-bridge/releases/download/v0.4.0/agenthelm_0.4.0_linux_amd64.tar.gz"
      sha256 "2fe9085c7ad1e1d685c049dc85581730173a2d808fcddf879034323ebef0dcae"
    end
  end

  def install
    bin.install "agenthelm"
  end

  def caveats
    <<~EOS
      To install and start the persistent background bridge service, then print your pairing QR:
        agenthelm service install
        agenthelm pair

      (Optional) Install Claude Code local approval hooks:
        agenthelm setup
    EOS
  end

  test do
    assert_match "agenthelm 0.4.0", shell_output("#{bin}/agenthelm version")
  end
end
