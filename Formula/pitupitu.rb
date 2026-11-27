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
    root_url "https://github.com/klarluft/pitupitu/releases/download/v0.16.2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "1d09c53e1c503366d5db8171f371e0c12edeca6756268453e4061228d284a52d"
    sha256 cellar: :any_skip_relocation, sequoia:       "68ebe93120e35f737868227ef27fbe31195d56e4367757eaa47a132fde5c0fb8"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "b2c74f8da598b11ca23b385dfb0b951e16b5af8089cac5629f5dad23a0d93f5b"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "c0d74215817f42f3601f902cb1fc7f4113a3577ba160ab0658d1f67439b64c0b"
  end

  on_macos do
    on_arm do
      url "https://github.com/klarluft/pitupitu/releases/download/v0.16.2/pitupitu-aarch64-apple-darwin.tar.gz"
      sha256 "e5d085b17a4e61d55bdff974474a0a8f0f5c536502ec002a3fe91e616031eb76"
    end
    on_intel do
      url "https://github.com/klarluft/pitupitu/releases/download/v0.16.2/pitupitu-x86_64-apple-darwin.tar.gz"
      sha256 "530b9301a3db2bea9a5c833f71a00143b8a487cbd4f36682df969e504f228517"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/klarluft/pitupitu/releases/download/v0.16.2/pitupitu-aarch64-unknown-linux-musl.tar.gz"
      sha256 "29a8bffcd26fc673e4b1991f9371eb4a03d7299ef42e660677d644b642f65337"
    end
    on_intel do
      url "https://github.com/klarluft/pitupitu/releases/download/v0.16.2/pitupitu-x86_64-unknown-linux-musl.tar.gz"
      sha256 "13d0804ed83b207f0c0769ffb5b3ab21bb66a350821656160599286888c860bd"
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
