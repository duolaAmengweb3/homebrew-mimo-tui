class MimoTui < Formula
  desc "Native open-source terminal AI coding agent for Xiaomi MiMo"
  homepage "https://mimo-tui.pages.dev"
  version "0.3.0-alpha.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/duolaAmengweb3/mimo-tui/releases/download/v0.3.0-alpha.1/mimo-aarch64-apple-darwin.tar.gz"
      sha256 "REPLACE_AT_RELEASE"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/duolaAmengweb3/mimo-tui/releases/download/v0.3.0-alpha.1/mimo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "REPLACE_AT_RELEASE"
    end
    on_arm do
      url "https://github.com/duolaAmengweb3/mimo-tui/releases/download/v0.3.0-alpha.1/mimo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "REPLACE_AT_RELEASE"
    end
  end

  def install
    bin.install Dir["mimo-*/mimo"].first
  end

  test do
    assert_match "mimo", shell_output("#{bin}/mimo --version")
  end
end
