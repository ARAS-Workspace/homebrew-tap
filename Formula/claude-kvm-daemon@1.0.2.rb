class ClaudeKvmDaemonAT102 < Formula
  desc "Native VNC client daemon for AI-driven desktop control (archived 1.0.2)"
  homepage "https://github.com/ARAS-Workspace/claude-kvm/tree/archive/v2.0.12"
  url "https://github.com/ARAS-Workspace/claude-kvm/releases/download/daemon-v1.0.2/claude-kvm-daemon-1.0.2-darwin-arm64.tar.gz"
  version "1.0.2"
  sha256 "623c8dac8cf4bef515be108abedd9f9aeb4ee286a5bac2c77a339f7a41741674"
  license "MIT"

  keg_only :versioned_formula

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "claude-kvm-daemon"
  end

  def caveats
    <<~EOS
      This is the archived 1.0.2 daemon, paired with the npm package claude-kvm@2.0.12.
      It is keg-only; point CLAUDE_KVM_DAEMON_PATH at:
        #{opt_bin}/claude-kvm-daemon
    EOS
  end

  test do
    assert_match "claude-kvm-daemon", shell_output("#{bin}/claude-kvm-daemon --help")
  end
end
