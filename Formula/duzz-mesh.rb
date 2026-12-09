# Duzz Mesh: this Mac as a device farm for coding agents.
# Rendered by services/edge-host/scripts/mesh_formula.sh (https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.09.4/duzz-mesh-2026.12.09.4-arm64.tar.gz, 60e9296c659d9aad1dfb40308f82dbc53ea9b51929ee1383eb6cfe1ce576dc38, 2026.12.09.4,
# https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.09.4, arm64_sequoia, eacbe9adaf26b15268eca361ac1fb3412e8e77148a370b8a599efe0e161ba5d7).
#
# A formula POURED FROM A BOTTLE (scripts/mesh_bottle.sh): a formula built from source needs
# the Command Line Tools, and a cask's download is quarantined, so Gatekeeper kills the
# bundled CPython. A poured bottle needs neither. `duzz-mesh setup` starts the service.
class DuzzMesh < Formula
  desc "Your Mac as a device farm for coding agents: simulators, live streams, an MCP"
  homepage "https://duzz.ai"
  url "https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.09.4/duzz-mesh-2026.12.09.4-arm64.tar.gz"
  version "2026.12.09.4"
  sha256 "60e9296c659d9aad1dfb40308f82dbc53ea9b51929ee1383eb6cfe1ce576dc38"

  bottle do
    root_url "https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.09.4"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "eacbe9adaf26b15268eca361ac1fb3412e8e77148a370b8a599efe0e161ba5d7"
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
      Next, check this Mac and fix what's missing (the service, your coding agents):

        duzz-mesh setup

      Android emulators and USB phones work as installed. iOS simulators also need
      Xcode from the App Store (open it once); without it Mesh runs Android only.

      Mesh sends anonymous usage stats (never app names, device names, files or
      logs). Turn off: `duzz-mesh telemetry off` or DO_NOT_TRACK=1. Details:
      https://github.com/duzz-ai/homebrew-mesh/blob/main/TELEMETRY.md
    EOS
  end

  test do
    assert_match "device farm", shell_output("#{bin}/duzz-mesh --help")
  end
end
