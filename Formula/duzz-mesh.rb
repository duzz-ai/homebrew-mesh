# Duzz Mesh: this Mac as a device farm for coding agents.
# Rendered by services/edge-host/scripts/mesh_formula.sh (https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.08.10/duzz-mesh-2026.12.08.10-arm64.tar.gz, dfa2d9c554dfe492c5cb52e747190649ca093aff27cb6596637bbeee6a2549d2, 2026.12.08.10,
# https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.08.10, arm64_sequoia, 3ca52b0c3275dfb525e3df35a13faa7cd8aa2b7be130f2c9bba7803ca464abf4).
#
# A formula POURED FROM A BOTTLE (scripts/mesh_bottle.sh): a formula built from source needs
# the Command Line Tools, and a cask's download is quarantined, so Gatekeeper kills the
# bundled CPython. A poured bottle needs neither. `duzz-mesh setup` starts the service.
class DuzzMesh < Formula
  desc "Your Mac as a device farm for coding agents: simulators, live streams, an MCP"
  homepage "https://duzz.ai"
  url "https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.08.10/duzz-mesh-2026.12.08.10-arm64.tar.gz"
  version "2026.12.08.10"
  sha256 "dfa2d9c554dfe492c5cb52e747190649ca093aff27cb6596637bbeee6a2549d2"

  bottle do
    root_url "https://github.com/duzz-ai/homebrew-mesh/releases/download/v2026.12.08.10"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "3ca52b0c3275dfb525e3df35a13faa7cd8aa2b7be130f2c9bba7803ca464abf4"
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
