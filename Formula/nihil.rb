class Nihil < Formula
  desc "Programming language with no keywords, compiled straight to native code"
  homepage "https://nihil-lang.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihillang/nihil/releases/download/v4.19.0/nihil-macos-arm64.tar.gz"
      sha256 "839a0652f122f80d79d6ec0dcb0af1cb50ed0a720d104d2882152a550fc587ac"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nihillang/nihil/releases/download/v4.19.0/nihil-linux-x86_64.tar.gz"
      sha256 "2799bf0d20c7df00662d6e37a69c152f81a936e1a952b3b6ae2ce282df4609e2"
    end
    on_arm do
      url "https://github.com/nihillang/nihil/releases/download/v4.19.0/nihil-linux-arm64.tar.gz"
      sha256 "d54b306eb7950f1c2bbeb9791c7db656b1f6329f90fb4a1c7ec6156e20fbef41"
    end
  end

  def install
    odie "Nihil supports macOS on Apple silicon, and Linux on x86_64 and on ARM64" if OS.mac? && Hardware::CPU.intel?
    prefix.install Dir["*"]
  end

  def caveats
    on_macos do
      <<~EOS
        Compiling needs the Xcode Command Line Tools (xcode-select --install).
        The IDE: nihil ide
      EOS
    end
    on_linux do
      on_arm do
        "Compiling needs as and ld (binutils)."
      end
    end
  end

  test do
    (testpath/"hello.nihil").write ">> \"Hello, Nihil!\\n\";\n"
    assert_equal "Hello, Nihil!\n", shell_output("#{bin}/nihil run #{testpath}/hello.nihil")
    system bin/"nihil", testpath/"hello.nihil", testpath/"hello"
    assert_equal "Hello, Nihil!\n", shell_output(testpath/"hello")
  end
end
