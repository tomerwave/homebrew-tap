class Godlint < Formula
  desc "Deterministic code-policy engine for polyglot repositories"
  homepage "https://github.com/tomerwave/godlint"
  version "0.11.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tomerwave/godlint/releases/download/v0.11.0/godlint-aarch64-apple-darwin.tar.gz"
      sha256 "10a46bcc2c0e5634818f94841ab736bd475f46ce4bc00704a24b4c22ac1343f6"

      define_method(:install) do
        bin.install "godlint"
      end
    end

    if Hardware::CPU.intel?
      url "https://github.com/tomerwave/godlint/releases/download/v0.11.0/godlint-x86_64-apple-darwin.tar.gz"
      sha256 "f9949d0a8c108a89bc1af88e99acc8e2973ef7380bd0911c2bf3fd90dde9a127"

      define_method(:install) do
        bin.install "godlint"
      end
    end
  end
end
