class Jolt < Formula
  desc "Clojure implementation on Chez Scheme — no JVM"
  homepage "https://jolt-lang.github.io/"
  license "EPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jolt-lang/jolt/releases/download/v0.8.32/jolt-v0.8.32-aarch64-macos.tar.gz"
      sha256 "97cc4227b6fe2b61a6f6fb0bb3e39d75baf0d2473f411ead00d87d9244cd09e5"
    end
    on_intel do
      url "https://github.com/jolt-lang/jolt/releases/download/v0.8.32/jolt-v0.8.32-x86_64-macos.tar.gz"
      sha256 "61b076a2212239b3fe3020263d364178ebb9ae335efb79092ea79fc4d7c3814a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jolt-lang/jolt/releases/download/v0.8.32/jolt-v0.8.32-x86_64-linux.tar.gz"
      sha256 "947c850f1b8ba3a6b15da8f9584f411729107f30c190738193897289d22bca21"
    end
  end

  def install
    bin.install "jolt"
  end

  test do
    assert_equal "3", shell_output("#{bin}/jolt -e '(+ 1 2)'").strip
  end
end
