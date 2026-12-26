class ZsaHelper < Formula
  desc "Unofficial overlay with the active layer of a ZSA Voyager keyboard"
  homepage "https://github.com/ajmasia/macos-zsa-helper"
  url "https://github.com/ajmasia/macos-zsa-helper/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f5aab1b1a2c3c1d2ad7d3d8e61fe10be825dd2ed19e1d747c70d7b7c45596208"
  license "GPL-3.0-or-later"
  head "https://github.com/ajmasia/macos-zsa-helper.git", branch: "main"

  depends_on macos: :sequoia

  def install
    # Homebrew already builds in a sandbox, and another one cannot run inside it.
    system "scripts/make-app.sh", "--disable-sandbox"
    prefix.install "build/ZSA Helper.app"
    (bin/"zsa-helper").write <<~SH
      #!/bin/bash
      exec open "#{opt_prefix}/ZSA Helper.app"
    SH
  end

  def caveats
    <<~EOS
      Open it with:
        zsa-helper
      It has no Dock icon: look for half a keyboard in the menu bar.

      After an update, quit the app and open it again. If it opens at login, switch
      that off and on again in its preferences.
    EOS
  end

  test do
    assert_path_exists prefix/"ZSA Helper.app/Contents/MacOS/ZSAHelper"
    system "codesign", "--verify", "--strict", prefix/"ZSA Helper.app"
  end
end
