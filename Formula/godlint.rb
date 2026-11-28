class Godlint < Formula
  desc "Deterministic code-policy engine for polyglot repositories"
  homepage "https://github.com/tomerwave/godlint"
  version "0.13.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tomerwave/godlint/releases/download/v0.13.0/godlint-aarch64-apple-darwin.tar.gz"
      sha256 "9a1ff8cd6c4908cd7ffbb24fa7179ab72d66e97b019962b7572d9c21c6def835"

      define_method(:install) do
        bin.install "godlint"
      end
    end

    if Hardware::CPU.intel?
      url "https://github.com/tomerwave/godlint/releases/download/v0.13.0/godlint-x86_64-apple-darwin.tar.gz"
      sha256 "dd5105ac5d4e3f39fbd8256460e4101c0a011046fa9d0fb9cf79137aab85d389"

      define_method(:install) do
        bin.install "godlint"
      end
    end
  end
end
