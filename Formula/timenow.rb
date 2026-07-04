class Timenow < Formula
  desc "Fullscreen terminal digital clock (HH:MM) with blinking colon"
  homepage "https://github.com/shogoisaji/TimeNow"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/shogoisaji/TimeNow/releases/download/v0.1.0/timenow-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "b56f03888824443428bcffb1f1190632e04dc454c30ead2693da7bc366aab6aa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/shogoisaji/TimeNow/releases/download/v0.1.0/timenow-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "28538d1c7c05fe220e3a2fb4a26747d916374cc39a8a973417b6936ee1801835"
    end
  end

  def install
    bin.install "timenow"
  end

  test do
    assert_predicate bin/"timenow", :executable?
  end
end
