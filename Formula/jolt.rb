class Jolt < Formula
  desc "Clojure implementation on Chez Scheme — no JVM"
  homepage "https://jolt-lang.github.io/"
  license "EPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jolt-lang/jolt/releases/download/v0.8.35/jolt-v0.8.35-aarch64-macos.tar.gz"
      sha256 "d451ed3738211fd3c03f8cf1cdbf20eaa6d5b6779ec39b6adfc023dc04807b41"
    end
    on_intel do
      url "https://github.com/jolt-lang/jolt/releases/download/v0.8.35/jolt-v0.8.35-x86_64-macos.tar.gz"
      sha256 "e1845a25c2a7696664b1ebe16142fd708a203476f9cb605b92347e34812cb6d1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jolt-lang/jolt/releases/download/v0.8.35/jolt-v0.8.35-x86_64-linux.tar.gz"
      sha256 "774b9df94720c9949cd8c3a4587c620b8d18098df4c29ff9a61dbb41f49e620f"
    end
  end

  def install
    bin.install "jolt"
  end

  test do
    assert_equal "3", shell_output("#{bin}/jolt -e '(+ 1 2)'").strip
  end
end
