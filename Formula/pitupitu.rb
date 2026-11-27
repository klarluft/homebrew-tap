# The Homebrew formula for pitupitu, as a template.
#
# The release workflow fills in the version and the four checksums from the
# tarballs it has just built (`fill.sh` next to this file) and attaches the
# result to the release as `pitupitu.rb`. klarluft/homebrew-tap copies that
# file in as it is, so the formula and the binaries it points at come from
# the same run. Homebrew reads the version from the `v…` in the URLs.
#
# The placeholder below the license becomes the bottle block: one bottle per platform, made by
# `bottle.sh` from the same tarballs. Homebrew pours a bottle as it is,
# while installing a formula without one counts as building from source,
# which Homebrew refuses on a Mac whose Xcode or Command Line Tools are
# older than it wants (on Linux, without a compiler), though nothing here
# is compiled.
class Pitupitu < Formula
  desc "Links this machine's coding agents to pitupitu, a voice assistant"
  homepage "https://pitupitu.chat"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/klarluft/pitupitu/releases/download/v0.16.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "16949a96f38aa0cec1d3f7e1e02e44447a350992ec73453355ed55bf867a07ea"
    sha256 cellar: :any_skip_relocation, sequoia:       "76e7e557ff2fec40a3de1366fc479974912ab80b4d664b42f11c6e85be8089dd"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "886e5f3d7eeec05dc2bf29192717ccbd864163a0e77c9e4a22f6f74b3772a755"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "0eab0971426c7962fc6fb1bd7db3b96cc87c8e29ec283a0c84bed28fc1e6a297"
  end

  on_macos do
    on_arm do
      url "https://github.com/klarluft/pitupitu/releases/download/v0.16.1/pitupitu-aarch64-apple-darwin.tar.gz"
      sha256 "ffa2f84a087d22f38e3ae082e17a1e289e18cf617a393722daf93900168c1f14"
    end
    on_intel do
      url "https://github.com/klarluft/pitupitu/releases/download/v0.16.1/pitupitu-x86_64-apple-darwin.tar.gz"
      sha256 "5b1e1b64f354096bf6ad8f97f08c6ea9191e1baed96e13207313994f9d7fcc9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/klarluft/pitupitu/releases/download/v0.16.1/pitupitu-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c39160ea176a6c444c58d633909f39d0ea1d3b85b9e0ad57c6a7e3477adad799"
    end
    on_intel do
      url "https://github.com/klarluft/pitupitu/releases/download/v0.16.1/pitupitu-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f50abcd790393ae8df3a189c0316476595958178b100d03e1a5fd3325575a404"
    end
  end

  def install
    if OS.mac? && File.directory?("pitupitu.app")
      # The signed app: macOS remembers the person's privacy answers by its
      # identifier, which survives upgrades (the Cellar folder does not).
      prefix.install "pitupitu.app"
      bin.install_symlink prefix/"pitupitu.app/Contents/MacOS/pitupitu"
    else
      bin.install "pitupitu"
    end
  end

  def caveats
    <<~EOS
      To sign this machine in and start pitupitu now and at every login:

        pitupitu setup

      pitupitu runs your agents in herdr; setup offers to install it when
      it is missing. Keep herdr open in a terminal (run `herdr`) so
      pitupitu can reach your agents. After `brew upgrade pitupitu`, run `pitupitu setup` again so the
      service restarts on the new version. Before `brew uninstall pitupitu`,
      run `pitupitu uninstall` to remove the service.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitupitu --version")
  end
end
