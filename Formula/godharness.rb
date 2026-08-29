class Godharness < Formula
  desc "Agent-context and documentation-governance framework"
  homepage "https://github.com/tomerwave/godharness"
  version "0.1.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tomerwave/godharness/releases/download/v0.1.8/godharness-aarch64-apple-darwin.tar.gz"
      sha256 "0d1c5aa2498fe95411615f1c659d8c6f911fb47348369b9b917eee9791ea705d"

      define_method(:install) do
        bin.install "godharness"
      end
    end

    if Hardware::CPU.intel?
      url "https://github.com/tomerwave/godharness/releases/download/v0.1.8/godharness-x86_64-apple-darwin.tar.gz"
      sha256 "527ea5233fb4b7bdcc9c84032a4946810075d864dee2dd93f7f2c43605d474d8"

      define_method(:install) do
        bin.install "godharness"
      end
    end
  end
end
