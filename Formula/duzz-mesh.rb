# Duzz Mesh: this Mac as a device farm for coding agents.
# Rendered by services/edge-host/scripts/mesh_formula.sh (https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.07.7/duzz-mesh-2026.12.07.7-arm64.tar.gz, bb60815891bc3e43a6903bc3826da9cc317371cc57b78427fcafa4a34bde7de3, 2026.12.07.7,
# https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.07.7, arm64_sequoia, 9513e995b7b01f982837eeeb8df0c8a00456be9ce70044124a998b603c9a1e67).
#
# A formula POURED FROM A BOTTLE (scripts/mesh_bottle.sh): a formula built from source needs
# the Command Line Tools, and a cask's download is quarantined, so Gatekeeper kills the
# bundled CPython. A poured bottle needs neither. `duzz-mesh setup` starts the service.
class DuzzMesh < Formula
  desc "Your Mac as a device farm for coding agents: simulators, live streams, an MCP"
  homepage "https://duzz.ai"
  url "https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.07.7/duzz-mesh-2026.12.07.7-arm64.tar.gz"
  version "2026.12.07.7"
  sha256 "bb60815891bc3e43a6903bc3826da9cc317371cc57b78427fcafa4a34bde7de3"

  bottle do
    root_url "https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.07.7"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "9513e995b7b01f982837eeeb8df0c8a00456be9ce70044124a998b603c9a1e67"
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
