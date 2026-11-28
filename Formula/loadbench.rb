class Loadbench < Formula
  desc "Zero-compile Rust load testing engine for AI-driven testing and CI/CD regression gates"
  homepage "https://loadbench.dev"
  version "0.2.0"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://github.com/rkl1975/loadbench/releases/download/v0.2.0/loadbench-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "0675549bd2f8156f62e6310912ef46dca1795a0304bca9150372701ce12a8dfd"
    end
    on_intel do
      url "https://github.com/rkl1975/loadbench/releases/download/v0.2.0/loadbench-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "f91187072c8839e2ff45a9c4fd8b45775f1322ab2170dc8e3b68b7643b47ab40"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rkl1975/loadbench/releases/download/v0.2.0/loadbench-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "722af7e87fef8488ecafee4afbdb7d128105ec9aa7e2077379f2cd4a0cd59a9d"
    end
    on_intel do
      url "https://github.com/rkl1975/loadbench/releases/download/v0.2.0/loadbench-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2ab594dab35d6aa2cda476bc4879d3a72e83ecb23de5b6861e9da40e2204b806"
    end
  end

  def install
    bin.install "loadbench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loadbench --version")
  end
end
