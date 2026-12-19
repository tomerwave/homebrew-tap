class Godlint < Formula
  desc "Deterministic code-policy engine for polyglot repositories"
  homepage "https://github.com/tomerwave/godlint"
  version "0.15.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tomerwave/godlint/releases/download/v0.15.1/godlint-aarch64-apple-darwin.tar.gz"
      sha256 "3b5c08eaad419c581718981d04d1bd7e8a6ed9b108c5e739e0dabbbb31d7a25b"

      define_method(:install) do
        bin.install "godlint"
      end
    end

    if Hardware::CPU.intel?
      url "https://github.com/tomerwave/godlint/releases/download/v0.15.1/godlint-x86_64-apple-darwin.tar.gz"
      sha256 "b876c22207a3df57caece5e0f6a1a57d109fcb51c6d7072670d94fe4f544000e"

      define_method(:install) do
        bin.install "godlint"
      end
    end
  end
end
