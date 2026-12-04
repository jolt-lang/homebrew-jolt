class Jolt < Formula
  desc "Clojure implementation on Chez Scheme — no JVM"
  homepage "https://jolt-lang.github.io/"
  license "EPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jolt-lang/jolt/releases/download/v0.8.33/jolt-v0.8.33-aarch64-macos.tar.gz"
      sha256 "b84705165e9def168c22af0a476905d02b4df3ad4f0e81c208423bc27b456b35"
    end
    on_intel do
      url "https://github.com/jolt-lang/jolt/releases/download/v0.8.33/jolt-v0.8.33-x86_64-macos.tar.gz"
      sha256 "3b6397add688fbdbea07adea9ebd9692a0c97ba989eda4c863f6b9a5bc9c1543"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jolt-lang/jolt/releases/download/v0.8.33/jolt-v0.8.33-x86_64-linux.tar.gz"
      sha256 "03e816f3ac4c1ef014d682db557aa7aa47f30309af584051b74a65b4620032d3"
    end
  end

  def install
    bin.install "jolt"
  end

  test do
    assert_equal "3", shell_output("#{bin}/jolt -e '(+ 1 2)'").strip
  end
end
