class Godharness < Formula
  desc "Agent-context and documentation-governance framework"
  homepage "https://github.com/tomerwave/godharness"
  version "0.1.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tomerwave/godharness/releases/download/v0.1.12/godharness-aarch64-apple-darwin.tar.gz"
      sha256 "7f58897617562c1b97d4b42eb7c5b3c49aa8669bfa547022af8a65af51683ba2"

      define_method(:install) do
        bin.install "godharness"
      end
    end

    if Hardware::CPU.intel?
      url "https://github.com/tomerwave/godharness/releases/download/v0.1.12/godharness-x86_64-apple-darwin.tar.gz"
      sha256 "9423a8854ec0655074bd0776254e64050527ccdda68d6b0050515dbab96d0cfb"

      define_method(:install) do
        bin.install "godharness"
      end
    end
  end
end
