class Godlint < Formula
  desc "Deterministic code-policy engine for polyglot repositories"
  homepage "https://github.com/tomerwave/godlint"
  version "0.15.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tomerwave/godlint/releases/download/v0.15.0/godlint-aarch64-apple-darwin.tar.gz"
      sha256 "4b45f77985fd4c16046caa3cb08f076d9dda5e0209832eb111a53574f2933dc2"

      define_method(:install) do
        bin.install "godlint"
      end
    end

    if Hardware::CPU.intel?
      url "https://github.com/tomerwave/godlint/releases/download/v0.15.0/godlint-x86_64-apple-darwin.tar.gz"
      sha256 "aced6ff21fe7b0fb373d9b29d0ac4a589fc2b5e1b57b405aa66017d97e1c6e13"

      define_method(:install) do
        bin.install "godlint"
      end
    end
  end
end
