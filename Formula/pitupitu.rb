# The Homebrew formula for pitupitu, as a template.
#
# The release workflow fills in the version and the four checksums from the
# tarballs it has just built (`fill.sh` next to this file) and attaches the
# result to the release as `pitupitu.rb`. klarluft/homebrew-tap copies that
# file in as it is, so the formula and the binaries it points at come from
# the same run. Homebrew reads the version from the `v…` in the URLs.
class Pitupitu < Formula
  desc "Links this machine's coding agents to pitupitu, a voice assistant"
  homepage "https://pitupitu.chat"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/klarluft/pitupitu/releases/download/v0.16.0/pitupitu-aarch64-apple-darwin.tar.gz"
      sha256 "9a6632382420bbe790377eb549d0b79f5f3638f3c3c74c4dde6c139672e19730"
    end
    on_intel do
      url "https://github.com/klarluft/pitupitu/releases/download/v0.16.0/pitupitu-x86_64-apple-darwin.tar.gz"
      sha256 "4343469cc45447ba6f8b75cdf588b5337a1a5fc06026dfc1e9b3daf9b38f9fac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/klarluft/pitupitu/releases/download/v0.16.0/pitupitu-aarch64-unknown-linux-musl.tar.gz"
      sha256 "13c8abb0feb712a250cb52c7ad5c68b9a0e9aab4670fc270d3327decd9171ef0"
    end
    on_intel do
      url "https://github.com/klarluft/pitupitu/releases/download/v0.16.0/pitupitu-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5f82fba4dabc8b9647e74de8fe007906db3861c4be62fa841bbf2a2dcc618f8e"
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
