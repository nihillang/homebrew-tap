class Nihil < Formula
  desc "Programming language with no keywords, compiled straight to native code"
  homepage "https://nihil-lang.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihillang/nihil/releases/download/v4.18.0/nihil-macos-arm64.tar.gz"
      sha256 "474426d54575a4b0770c20c755b7beef6c3b8f9ad54b127494e1dccdcec65d0e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nihillang/nihil/releases/download/v4.18.0/nihil-linux-x86_64.tar.gz"
      sha256 "c7f2f151e0447e8fc680fe1821da75ab57d828abcd53eecce72c86329cf9117e"
    end
    on_arm do
      url "https://github.com/nihillang/nihil/releases/download/v4.18.0/nihil-linux-arm64.tar.gz"
      sha256 "08fe92e82956644a8d91cdd30f1903b86215b4fa5c7cc3ef512ee47b9b7d4c08"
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
