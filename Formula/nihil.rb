class Nihil < Formula
  desc "Programming language with no keywords, compiled straight to native code"
  homepage "https://nihil-lang.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihillang/nihil/releases/download/v4.17.0/nihil-macos-arm64.tar.gz"
      sha256 "dbb771cb0bd22e024f13e1b38dede3adcc7ada94fbb0be172114d510e209eec2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nihillang/nihil/releases/download/v4.17.0/nihil-linux-x86_64.tar.gz"
      sha256 "8dcbdbde22437e23039012c268c8a38128628aea8b612d7a9a4850c8dfdf0021"
    end
    on_arm do
      url "https://github.com/nihillang/nihil/releases/download/v4.17.0/nihil-linux-arm64.tar.gz"
      sha256 "57397fb9ec2a53693bb2f7f437568cea45d5fa36ab15f061103e1aa4eb74493c"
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
