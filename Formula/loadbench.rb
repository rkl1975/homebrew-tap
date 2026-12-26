class Loadbench < Formula
  desc "Single-binary Rust load testing engine for CI gates, AI/LLM, and clusters"
  homepage "https://loadbench.dev"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/rkl1975/loadbench/releases/download/v1.0.0/loadbench-v1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "a5fc17d4aed26cab9594c7ad5bef5a4f7c3b4814668e3dc59a7422d500751db4"
    end
    on_intel do
      url "https://github.com/rkl1975/loadbench/releases/download/v1.0.0/loadbench-v1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "b4f95ccc9098a112e25884b0eadd49862668858f0c3193298d3602764efb98a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rkl1975/loadbench/releases/download/v1.0.0/loadbench-v1.0.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ac854b635a626a709a8ad4a76c25c3643c016599119ac71d59931f5a80602c76"
    end
    on_intel do
      url "https://github.com/rkl1975/loadbench/releases/download/v1.0.0/loadbench-v1.0.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8865398a393500446e2b7d4c7baf9bc06a78ec284543010cdef367aa1f2144d1"
    end
  end

  def install
    bin.install "loadbench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loadbench --version")
  end
end
