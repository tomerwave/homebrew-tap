class Godharness < Formula
  desc "Agent-context and documentation-governance framework"
  homepage "https://github.com/tomerwave/godharness"
  version "0.1.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tomerwave/godharness/releases/download/v0.1.9/godharness-aarch64-apple-darwin.tar.gz"
      sha256 "edc11c06b6de31550516c81b0e281485453068818972677aaee25051e338b1f5"

      define_method(:install) do
        bin.install "godharness"
      end
    end

    if Hardware::CPU.intel?
      url "https://github.com/tomerwave/godharness/releases/download/v0.1.9/godharness-x86_64-apple-darwin.tar.gz"
      sha256 "6dcd85ed74b5b690073d761bafd8ccdbe9a2880fadaa79e2c1b47d5578ed92e3"

      define_method(:install) do
        bin.install "godharness"
      end
    end
  end
end
