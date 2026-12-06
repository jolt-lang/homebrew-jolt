class Jolt < Formula
  desc "Clojure implementation on Chez Scheme — no JVM"
  homepage "https://jolt-lang.github.io/"
  license "EPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jolt-lang/jolt/releases/download/v0.8.34/jolt-v0.8.34-aarch64-macos.tar.gz"
      sha256 "d77a72a138113f5547c6df6e1411f0cefe50dfcdc33d3da9780bebe4d371491d"
    end
    on_intel do
      url "https://github.com/jolt-lang/jolt/releases/download/v0.8.34/jolt-v0.8.34-x86_64-macos.tar.gz"
      sha256 "8589da3cfc7851c0245027e0bd15ef1c3144aa7946299df285bd93219a2bb7c4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jolt-lang/jolt/releases/download/v0.8.34/jolt-v0.8.34-x86_64-linux.tar.gz"
      sha256 "d486cdd8c87c4ad65851e437e2c18c8ee5decce156b5bc7b016882bc22484462"
    end
  end

  def install
    bin.install "jolt"
  end

  test do
    assert_equal "3", shell_output("#{bin}/jolt -e '(+ 1 2)'").strip
  end
end
