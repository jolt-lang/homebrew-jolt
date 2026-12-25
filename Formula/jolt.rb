class Jolt < Formula
  desc "Clojure implementation on Chez Scheme — no JVM"
  homepage "https://jolt-lang.github.io/"
  license "EPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jolt-lang/jolt/releases/download/v0.8.37/jolt-v0.8.37-aarch64-macos.tar.gz"
      sha256 "2fe8e5b767603bdc47a75d3cdfc62e65622dd31456d93ac4d684886129dfdae6"
    end
    on_intel do
      url "https://github.com/jolt-lang/jolt/releases/download/v0.8.37/jolt-v0.8.37-x86_64-macos.tar.gz"
      sha256 "0cd6d20f1cd5d039f8b69d795be9c1bbb8a80749c697fda2076dcba6d8dd951a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jolt-lang/jolt/releases/download/v0.8.37/jolt-v0.8.37-x86_64-linux.tar.gz"
      sha256 "7a2192bca47911cc9038c47d75ff39950435ec0189a275077b6b420dd5b61eff"
    end
  end

  def install
    bin.install "jolt"
  end

  test do
    assert_equal "3", shell_output("#{bin}/jolt -e '(+ 1 2)'").strip
  end
end
