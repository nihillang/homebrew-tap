class Nihil < Formula
  desc "Programming language with no keywords, compiled straight to native code"
  homepage "https://nihil-lang.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihillang/nihil/releases/download/v4.20.0/nihil-macos-arm64.tar.gz"
      sha256 "187544242dc93a1ede5f73f4e2a92f6aacae53a75de7f2294b4c8e5a730b4dfc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nihillang/nihil/releases/download/v4.20.0/nihil-linux-x86_64.tar.gz"
      sha256 "5cb636c775b9d4cdc4b511588bc190f9429e0c62acc98d7604adb70485b443d6"
    end
    on_arm do
      url "https://github.com/nihillang/nihil/releases/download/v4.20.0/nihil-linux-arm64.tar.gz"
      sha256 "2fb2265677e102c7e8c05b2579b24c87117152f224db752bc876a823ab109149"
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
