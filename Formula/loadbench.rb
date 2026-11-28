class Loadbench < Formula
  desc "Zero-compile Rust load testing engine for AI-driven testing and CI/CD regression gates"
  homepage "https://loadbench.dev"
  version "0.3.0"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://github.com/rkl1975/loadbench/releases/download/v0.3.0/loadbench-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "d97c94d6309465e60bce867fc5b3102e57f9e20c7429868fdb4893c2e78b1043"
    end
    on_intel do
      url "https://github.com/rkl1975/loadbench/releases/download/v0.3.0/loadbench-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "7192b751b1f643aa2c3107aab2ee1e280aeb2c90d348646fde0e9068c1e0c172"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rkl1975/loadbench/releases/download/v0.3.0/loadbench-v0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f438b4a0ad340ffe55464627f025520eac657b8853f80b6ce649d849889d63fb"
    end
    on_intel do
      url "https://github.com/rkl1975/loadbench/releases/download/v0.3.0/loadbench-v0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1b30c18933338dbc6da6eae62c9f9ed572444990d030fa973b145c86b50b0623"
    end
  end

  def install
    bin.install "loadbench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loadbench --version")
  end
end
