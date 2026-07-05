class Timenow < Formula
  desc "Fullscreen terminal digital clock (HH:MM) with blinking colon"
  homepage "https://github.com/shogoisaji/TimeNow"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/shogoisaji/TimeNow/releases/download/v0.1.2/timenow-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "0156510eb51b48e5fec7dfb2d3dccaaca76f8f2eb0b8460f3289b3209b315a7a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/shogoisaji/TimeNow/releases/download/v0.1.2/timenow-v0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "68dad62315c8af89110c228d2f0129f413167210d0ebb044f71915a671993420"
    end
  end

  def install
    bin.install "timenow"
  end

  test do
    assert_predicate bin/"timenow", :executable?
  end
end
