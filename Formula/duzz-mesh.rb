# Duzz Mesh: this Mac as a device farm for coding agents.
# Rendered by services/edge-host/scripts/mesh_formula.sh (https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.07.20/duzz-mesh-2026.12.07.20-arm64.tar.gz, e47df4805ff66d2708b3a2ee5b58cdeee83fdcdb4e02e355cde7d6f05b47426c, 2026.12.07.20,
# https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.07.20, arm64_sequoia, 1861f54d1712f72ce4b4f724823aefd74c697067437dba02d666ce8a81c688ef).
#
# A formula POURED FROM A BOTTLE (scripts/mesh_bottle.sh): a formula built from source needs
# the Command Line Tools, and a cask's download is quarantined, so Gatekeeper kills the
# bundled CPython. A poured bottle needs neither. `duzz-mesh setup` starts the service.
class DuzzMesh < Formula
  desc "Your Mac as a device farm for coding agents: simulators, live streams, an MCP"
  homepage "https://duzz.ai"
  url "https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.07.20/duzz-mesh-2026.12.07.20-arm64.tar.gz"
  version "2026.12.07.20"
  sha256 "e47df4805ff66d2708b3a2ee5b58cdeee83fdcdb4e02e355cde7d6f05b47426c"

  bottle do
    root_url "https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.07.20"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "1861f54d1712f72ce4b4f724823aefd74c697067437dba02d666ce8a81c688ef"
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
  # LaunchAgent, which runs Homebrew's stable link. Nothing when none is installed.
  post_install_steps do
    run "duzz-mesh", args: ["service", "restart"], base: :bin, must_succeed: false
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
