# Duzz Mesh: this Mac as a device farm for coding agents.
# Rendered by services/edge-host/scripts/mesh_formula.sh (https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.07.15/duzz-mesh-2026.12.07.15-arm64.tar.gz, e8058cee61f4b075b642c33665f244ae146eab261e4870adcd15b9ebcb6723b1, 2026.12.07.15,
# https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.07.15, arm64_sequoia, 28fba862c15f311282561aed2283c0ea0c4ce3e50c14cac2b0666734930f895b).
#
# A formula POURED FROM A BOTTLE (scripts/mesh_bottle.sh): a formula built from source needs
# the Command Line Tools, and a cask's download is quarantined, so Gatekeeper kills the
# bundled CPython. A poured bottle needs neither. `duzz-mesh setup` starts the service.
class DuzzMesh < Formula
  desc "Your Mac as a device farm for coding agents: simulators, live streams, an MCP"
  homepage "https://duzz.ai"
  url "https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.07.15/duzz-mesh-2026.12.07.15-arm64.tar.gz"
  version "2026.12.07.15"
  sha256 "e8058cee61f4b075b642c33665f244ae146eab261e4870adcd15b9ebcb6723b1"

  bottle do
    root_url "https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.07.15"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "28fba862c15f311282561aed2283c0ea0c4ce3e50c14cac2b0666734930f895b"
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
