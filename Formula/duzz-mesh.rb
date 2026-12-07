# Duzz Mesh: this Mac as a device farm for coding agents.
# Rendered by services/edge-host/scripts/mesh_formula.sh (https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.07.13/duzz-mesh-2026.12.07.13-arm64.tar.gz, a1bb89cc8af72d4e36ae446f869733ecb4d64acd4d161b05d1f892271ce098ca, 2026.12.07.13,
# https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.07.13, arm64_sequoia, 8488761bd8181e421a6d90ded545f1fff0d897c7cb3e7aef58dc6d0c79317d2a).
#
# A formula POURED FROM A BOTTLE (scripts/mesh_bottle.sh): a formula built from source needs
# the Command Line Tools, and a cask's download is quarantined, so Gatekeeper kills the
# bundled CPython. A poured bottle needs neither. `duzz-mesh setup` starts the service.
class DuzzMesh < Formula
  desc "Your Mac as a device farm for coding agents: simulators, live streams, an MCP"
  homepage "https://duzz.ai"
  url "https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.07.13/duzz-mesh-2026.12.07.13-arm64.tar.gz"
  version "2026.12.07.13"
  sha256 "a1bb89cc8af72d4e36ae446f869733ecb4d64acd4d161b05d1f892271ce098ca"

  bottle do
    root_url "https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.07.13"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "8488761bd8181e421a6d90ded545f1fff0d897c7cb3e7aef58dc6d0c79317d2a"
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
