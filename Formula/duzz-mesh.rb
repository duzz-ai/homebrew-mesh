# Duzz Mesh: this Mac as a device farm for coding agents.
# Rendered by services/edge-host/scripts/mesh_formula.sh (https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.08.15/duzz-mesh-2026.12.08.15-arm64.tar.gz, 495d1302ca3acffb3702b4976a3adb4335e6c20e37e24a89385f2b1caaf88f08, 2026.12.08.15,
# https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.08.15, arm64_sequoia, 9d3734b4850caca3355bf59413377ee5faccd8654eefc65d75297cc1c461f0c0).
#
# A formula POURED FROM A BOTTLE (scripts/mesh_bottle.sh): a formula built from source needs
# the Command Line Tools, and a cask's download is quarantined, so Gatekeeper kills the
# bundled CPython. A poured bottle needs neither. `duzz-mesh setup` starts the service.
class DuzzMesh < Formula
  desc "Your Mac as a device farm for coding agents: simulators, live streams, an MCP"
  homepage "https://duzz.ai"
  url "https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.08.15/duzz-mesh-2026.12.08.15-arm64.tar.gz"
  version "2026.12.08.15"
  sha256 "495d1302ca3acffb3702b4976a3adb4335e6c20e37e24a89385f2b1caaf88f08"

  bottle do
    root_url "https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.08.15"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "9d3734b4850caca3355bf59413377ee5faccd8654eefc65d75297cc1c461f0c0"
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
    EOS
  end

  test do
    assert_match "device farm", shell_output("#{bin}/duzz-mesh --help")
  end
end
