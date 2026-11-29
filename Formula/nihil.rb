class Nihil < Formula
  desc "Programming language with no keywords, compiled straight to native code"
  homepage "https://nihil-lang.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihillang/nihil/releases/download/v4.18.1/nihil-macos-arm64.tar.gz"
      sha256 "48bda2e3392ce07d2132581dc8a99027b73d9735abe300bd32a159c34c39a9c2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nihillang/nihil/releases/download/v4.18.1/nihil-linux-x86_64.tar.gz"
      sha256 "a19dbd67178ddba1d879c56fcd37a3edbfd93a4eab1f91822b1e1de4d07d2c7e"
    end
    on_arm do
      url "https://github.com/nihillang/nihil/releases/download/v4.18.1/nihil-linux-arm64.tar.gz"
      sha256 "31e0dfbf219af5822600a7d614a86e8a4e176638483631913caff781b05aecf9"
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
