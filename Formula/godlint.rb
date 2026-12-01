class Godlint < Formula
  desc "Deterministic code-policy engine for polyglot repositories"
  homepage "https://github.com/tomerwave/godlint"
  version "0.14.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tomerwave/godlint/releases/download/v0.14.0/godlint-aarch64-apple-darwin.tar.gz"
      sha256 "0baf4266d26901640c3957c2725b72d505932285b15e51b6ca554eeea11705e5"

      define_method(:install) do
        bin.install "godlint"
      end
    end

    if Hardware::CPU.intel?
      url "https://github.com/tomerwave/godlint/releases/download/v0.14.0/godlint-x86_64-apple-darwin.tar.gz"
      sha256 "f7fbce9074ea1251a3b57c4830c42d90366c80f018ac948d786d7a66e2a9dede"

      define_method(:install) do
        bin.install "godlint"
      end
    end
  end
end
