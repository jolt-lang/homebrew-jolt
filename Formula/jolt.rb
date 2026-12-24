class Jolt < Formula
  desc "Clojure implementation on Chez Scheme — no JVM"
  homepage "https://jolt-lang.github.io/"
  license "EPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jolt-lang/jolt/releases/download/v0.8.36/jolt-v0.8.36-aarch64-macos.tar.gz"
      sha256 "9ee0c1b37a1ef4cbcfd8149e7e483b3132d8dc9223a768314b10dd10bd49d585"
    end
    on_intel do
      url "https://github.com/jolt-lang/jolt/releases/download/v0.8.36/jolt-v0.8.36-x86_64-macos.tar.gz"
      sha256 "35724d9a370575e4843d1b37a5ff133be5d32cbdc34844d407738bf1884e1403"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jolt-lang/jolt/releases/download/v0.8.36/jolt-v0.8.36-x86_64-linux.tar.gz"
      sha256 "5ae885558072d61df2d60ddd657220524473d2cefd760dbe4b0788d7ce58e9fa"
    end
  end

  def install
    bin.install "jolt"
  end

  test do
    assert_equal "3", shell_output("#{bin}/jolt -e '(+ 1 2)'").strip
  end
end
