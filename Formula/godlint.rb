class Godlint < Formula
  desc "Deterministic code-policy engine for polyglot repositories"
  homepage "https://github.com/tomerwave/godlint"
  version "0.12.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tomerwave/godlint/releases/download/v0.12.0/godlint-aarch64-apple-darwin.tar.gz"
      sha256 "0bc48c26693c0dcb2a783ebbbdf6f56569ab8da9c510a07159a6bfecdfd003a4"

      define_method(:install) do
        bin.install "godlint"
      end
    end

    if Hardware::CPU.intel?
      url "https://github.com/tomerwave/godlint/releases/download/v0.12.0/godlint-x86_64-apple-darwin.tar.gz"
      sha256 "ec1d6b51445d23590df3c483a34f45582e91eb83978efbc91ae46918df76aa7b"

      define_method(:install) do
        bin.install "godlint"
      end
    end
  end
end
