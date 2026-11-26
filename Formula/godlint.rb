class Godlint < Formula
  desc "Deterministic code-policy engine for polyglot repositories"
  homepage "https://github.com/tomerwave/godlint"
  version "0.10.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tomerwave/godlint/releases/download/v0.10.0/godlint-aarch64-apple-darwin.tar.gz"
      sha256 "d558a4e732c78741da45feed908039bf04261df2294883408e30ea4d958b2786"

      define_method(:install) do
        bin.install "godlint"
      end
    end

    if Hardware::CPU.intel?
      url "https://github.com/tomerwave/godlint/releases/download/v0.10.0/godlint-x86_64-apple-darwin.tar.gz"
      sha256 "4722c4449b55b8401b3ea794bdd989fa8501ddd9ca8c3cfc472cff585fd838c2"

      define_method(:install) do
        bin.install "godlint"
      end
    end
  end
end
