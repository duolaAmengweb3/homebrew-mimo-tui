class MimoTui < Formula
  desc "Native open-source terminal AI coding agent for Xiaomi MiMo"
  homepage "https://mimo-tui.pages.dev"
  version "0.3.0-alpha.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/duolaAmengweb3/mimo-tui/releases/download/v0.3.0-alpha.2/mimo-aarch64-apple-darwin.tar.gz"
      sha256 "5b9ccedce0062c625246ac09e4f8c31b92b0b4bcade79eb3bb5764f5d6057fe3"
    end
    on_intel do
      url "https://github.com/duolaAmengweb3/mimo-tui/releases/download/v0.3.0-alpha.2/mimo-x86_64-apple-darwin.tar.gz"
      sha256 "35ec8d9060242c977b1a1f63a6ed860b477c7e16aaa8fc909ed3034295ee434f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/duolaAmengweb3/mimo-tui/releases/download/v0.3.0-alpha.2/mimo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0598f39c33f779f75a098958c112683dcaf6859c6a656861038cf1d87a93b2aa"
    end
    on_arm do
      url "https://github.com/duolaAmengweb3/mimo-tui/releases/download/v0.3.0-alpha.2/mimo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a74a737b64d88e3a92851a21aa5a031ecdf4f2c8e1cf9d143847fe686f1a014e"
    end
  end

  def install
    bin.install Dir["mimo-*/mimo"].first
  end

  test do
    assert_match "mimo", shell_output("#{bin}/mimo --version")
  end
end
