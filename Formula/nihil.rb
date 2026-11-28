class Nihil < Formula
  desc "Programming language with no keywords, compiled straight to native code"
  homepage "https://nihil-lang.dev"
  version "4.16.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihillang/nihil/releases/download/v4.16.0/nihil-macos-arm64.tar.gz"
      sha256 "ca8f559e7d6d392996074c3b57b9db1ea8fdbc80d8fc0a8d19126d032f3607f6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nihillang/nihil/releases/download/v4.16.0/nihil-linux-x86_64.tar.gz"
      sha256 "15decf37fa746d672fa3294d45da5bb61e437dc3b5c3e2e1fa45176c98fa7840"
    end
  end

  def install
    odie "Nihil supports macOS on Apple silicon and Linux on x86_64" if OS.mac? && Hardware::CPU.intel?
    odie "Nihil supports macOS on Apple silicon and Linux on x86_64" if OS.linux? && Hardware::CPU.arm?
    prefix.install Dir["*"]
  end

  def caveats
    on_macos do
      <<~EOS
        Compiling needs the Xcode Command Line Tools (xcode-select --install).
        The IDE: nihil ide
      EOS
    end
  end

  test do
    (testpath/"hello.nihil").write ">> \"Hello, Nihil!\\n\";\n"
    assert_equal "Hello, Nihil!\n", shell_output("#{bin}/nihil run #{testpath}/hello.nihil")
    system bin/"nihil", testpath/"hello.nihil", testpath/"hello"
    assert_equal "Hello, Nihil!\n", shell_output(testpath/"hello")
  end
end
