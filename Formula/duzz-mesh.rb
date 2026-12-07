# Duzz Mesh: this Mac as a device farm for coding agents.
# Rendered by services/edge-host/scripts/mesh_formula.sh (https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.07.16/duzz-mesh-2026.12.07.16-arm64.tar.gz, 505a754b28ee5c131afa1b4e5eabbd87371820f3299674157448d614fa8f56c7, 2026.12.07.16,
# https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.07.16, arm64_sequoia, cb75f89678f4f149c59e22b4ad4f3b7c27af774e777395b236bbdc877e40b8a3).
#
# A formula POURED FROM A BOTTLE (scripts/mesh_bottle.sh): a formula built from source needs
# the Command Line Tools, and a cask's download is quarantined, so Gatekeeper kills the
# bundled CPython. A poured bottle needs neither. `duzz-mesh setup` starts the service.
class DuzzMesh < Formula
  desc "Your Mac as a device farm for coding agents: simulators, live streams, an MCP"
  homepage "https://duzz.ai"
  url "https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.07.16/duzz-mesh-2026.12.07.16-arm64.tar.gz"
  version "2026.12.07.16"
  sha256 "505a754b28ee5c131afa1b4e5eabbd87371820f3299674157448d614fa8f56c7"

  bottle do
    root_url "https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.07.16"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "cb75f89678f4f149c59e22b4ad4f3b7c27af774e777395b236bbdc877e40b8a3"
  end

  depends_on arch: :arm64
  depends_on :macos
  # meshd's own database and recordings store (a private cluster, its own ports).
  depends_on "fake-gcs-server"
  depends_on "postgresql@17"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"duzz-mesh"
  end

  # An upgrade leaves a running meshd on the old keg's (deleted) files: restart the
  # LaunchAgent (`duzz-mesh service start` wrote it), which runs Homebrew's stable link.
  def post_install
    plist = Pathname.new(Etc.getpwuid.dir)/"Library/LaunchAgents/ai.duzz.mesh.plist"
    return unless plist.exist?

    quiet_system "launchctl", "kickstart", "-k", "gui/#{Process.uid}/ai.duzz.mesh"
  end

  def caveats
    <<~EOS
      Next, check this Mac and fix what's missing (Xcode, the iOS runtime, the service,
      your coding agents):

        duzz-mesh setup
    EOS
  end

  test do
    assert_match "device farm", shell_output("#{bin}/duzz-mesh --help")
  end
end
