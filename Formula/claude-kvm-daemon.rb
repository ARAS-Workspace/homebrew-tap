class ClaudeKvmDaemon < Formula
  desc "Service that holds VNC connections, and the MCP server sessions reach it by"
  homepage "https://github.com/ARAS-Workspace/claude-kvm"
  url "https://github.com/ARAS-Workspace/claude-kvm/releases/download/daemon-v2.0.0/claude-kvm-daemon-2.0.0-darwin-arm64.tar.gz"
  # Named, because Homebrew reads "64" out of "arm64" in the archive's name
  version "2.0.0"
  sha256 "4fa1a7f5aa0cf0145a60809497946c6491db95ca5c7c3ff8564816bda8d8992b"
  license "GPL-3.0-or-later"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "claude-kvm-daemon"
    doc.install "licenses"
  end

  def caveats
    <<~EOS
      Create a profile for each target, then install the service:
        claude-kvm-daemon profile add <name> --host <host> --username <user>
        claude-kvm-daemon service install

      service install copies the program beside your profiles and runs that copy.
      After an upgrade run it again, so that the service runs the new version.
      Before uninstalling, remove the service: claude-kvm-daemon service uninstall

      The first generation, driven over stdin, is claude-kvm-daemon@1.0.2.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/claude-kvm-daemon --version").strip
    assert_match "profile", shell_output("#{bin}/claude-kvm-daemon --help")
  end
end
