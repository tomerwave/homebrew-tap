class Godlint < Formula
  desc "Deterministic code-policy engine for polyglot repositories"
  homepage "https://github.com/tomerwave/godlint"
  version "0.16.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tomerwave/godlint/releases/download/v0.16.0/godlint-aarch64-apple-darwin.tar.gz"
      sha256 "3ea833323da1b86b10fa00e98c654c6a083e45c9cbcbc02d2c4c1ac6a500dbbc"

      define_method(:install) do
        bin.install "godlint"
      end
    end

    if Hardware::CPU.intel?
      url "https://github.com/tomerwave/godlint/releases/download/v0.16.0/godlint-x86_64-apple-darwin.tar.gz"
      sha256 "f3ae5acb5688ffab26c500e78f53451ce3e3d0eb06e024d23711c9d0f4121070"

      define_method(:install) do
        bin.install "godlint"
      end
    end
  end
end
