class ZsaHelper < Formula
  desc "Unofficial overlay with the active layer of a ZSA Voyager keyboard"
  homepage "https://github.com/ajmasia/macos-zsa-helper"
  url "https://github.com/ajmasia/macos-zsa-helper/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "a05f4ad4a0b66da03b0ad7a4defb1f9df4655ff5fa0ad035bc4f824421fce35e"
  license "GPL-3.0-or-later"
  head "https://github.com/ajmasia/macos-zsa-helper.git", branch: "main"

  depends_on macos: :sequoia

  def install
    # Homebrew already builds in a sandbox, and another one cannot run inside it.
    system "scripts/make-app.sh", "--disable-sandbox"
    prefix.install "build/ZSA Helper.app"
    # A formula cannot write in /Applications: this command puts the app there.
    inreplace "scripts/zsa-helper", "@APP@", opt_prefix/"ZSA Helper.app"
    bin.install "scripts/zsa-helper"
  end

  def caveats
    <<~EOS
      Put the app in /Applications and open it, now and after each update, with:
        zsa-helper
      It has no Dock icon: look for half a keyboard in the menu bar.

      Before uninstalling, remove it from /Applications with:
        zsa-helper remove
    EOS
  end

  test do
    assert_path_exists prefix/"ZSA Helper.app/Contents/MacOS/ZSAHelper"
    assert_match "zsa-helper remove", shell_output("#{bin}/zsa-helper --help")
    system "codesign", "--verify", "--strict", prefix/"ZSA Helper.app"
  end
end
