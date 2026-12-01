class Godlint < Formula
  desc "Deterministic code-policy engine for polyglot repositories"
  homepage "https://github.com/tomerwave/godlint"
  version "0.14.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tomerwave/godlint/releases/download/v0.14.1/godlint-aarch64-apple-darwin.tar.gz"
      sha256 "15dfa91ef8e93e088a8ead12b53ba14ee9fa57faf7c2fa8617a447da169a3164"

      define_method(:install) do
        bin.install "godlint"
      end
    end

    if Hardware::CPU.intel?
      url "https://github.com/tomerwave/godlint/releases/download/v0.14.1/godlint-x86_64-apple-darwin.tar.gz"
      sha256 "719b303ff5364bf7a3eb32e7f70d54a1a5d7c7f01dd9e81f6487e34f642a0e46"

      define_method(:install) do
        bin.install "godlint"
      end
    end
  end
end
