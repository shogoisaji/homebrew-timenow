class Timenow < Formula
  desc "Fullscreen terminal digital clock (HH:MM) with blinking colon"
  homepage "https://github.com/shogoisaji/TimeNow"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/shogoisaji/TimeNow/releases/download/v0.1.1/timenow-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "820a7be49a77e9bf17cd2f23831569dec474fdb71d44286e59aaa059e7889fc9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/shogoisaji/TimeNow/releases/download/v0.1.1/timenow-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fdaf4a5320a449ea1e702450f2f9d23d529ab7ae29f892aec02e5bb9083b7729"
    end
  end

  def install
    bin.install "timenow"
  end

  test do
    assert_predicate bin/"timenow", :executable?
  end
end
