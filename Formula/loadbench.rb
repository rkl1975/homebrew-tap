class Loadbench < Formula
  desc "Zero-compile Rust load testing engine for AI-driven testing and CI/CD regression gates"
  homepage "https://loadbench.dev"
  version "0.2.1"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://github.com/rkl1975/loadbench/releases/download/v0.2.1/loadbench-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "9dd8c42e978c4da6f9c0f820c08b89be0ba56a2bf449381a044ce80ea1e7fdc1"
    end
    on_intel do
      url "https://github.com/rkl1975/loadbench/releases/download/v0.2.1/loadbench-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "a0db1f7431465acdbee0f849c975787f6d76763e048438eec82f16806e730223"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rkl1975/loadbench/releases/download/v0.2.1/loadbench-v0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "342d8a18a39efa79f40c57b6484a488cc891624f6bf94b713b626cfac3da230c"
    end
    on_intel do
      url "https://github.com/rkl1975/loadbench/releases/download/v0.2.1/loadbench-v0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "39256b8cc3c3e4a124ac815a2e4f802e07242e3a19702266b4330c5db5b713d0"
    end
  end

  def install
    bin.install "loadbench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loadbench --version")
  end
end
