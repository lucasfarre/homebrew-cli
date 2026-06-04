class Mockloc < Formula
  desc "Mock GPS locations on Android devices via ADB"
  homepage "https://github.com/freenowtech/mockloc"
  url "https://github.com/freenowtech/mockloc/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "b8a46e2df615798efad9c715477baed1979a933ec48e2d0ccc955bab448da733"
  license "Apache-2.0"

  depends_on "python@3"

  resource "apk" do
    url "https://github.com/freenowtech/mockloc/releases/download/v0.2.0/mockloc.apk"
    sha256 "0bedba07cd92f9d753011d2c805af78621a10bcdc35bf68f8c7660445c37602b"
  end

  def install
    bin.install "cli/mockloc.py" => "mockloc"
    python = Formula["python@3"].opt_bin/"python3"
    inreplace bin/"mockloc", "#!/usr/bin/env python3", "#!#{python}"

    resource("apk").stage do
      (share/"mockloc").install "mockloc.apk"
    end
  end

  def caveats
    <<~EOS
      mockloc requires 'adb' (Android Debug Bridge) to communicate with devices.

      If you don't have adb installed, you can install it with:
        brew install android-platform-tools
    EOS
  end

  test do
    assert_match "setup", shell_output("#{bin}/mockloc --help")
  end
end
