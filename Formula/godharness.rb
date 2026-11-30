class Godharness < Formula
  desc "Agent-context and documentation-governance framework"
  homepage "https://github.com/tomerwave/godharness"
  version "0.1.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tomerwave/godharness/releases/download/v0.1.11/godharness-aarch64-apple-darwin.tar.gz"
      sha256 "d4351c6e2c1c5d30318314f9aa96679f188e424df088725a3cf284b78d6eb288"

      define_method(:install) do
        bin.install "godharness"
      end
    end

    if Hardware::CPU.intel?
      url "https://github.com/tomerwave/godharness/releases/download/v0.1.11/godharness-x86_64-apple-darwin.tar.gz"
      sha256 "eb034ec499e3248a860b39a67cc9b3cd111ab2a426539ffc19f01934178d2e3f"

      define_method(:install) do
        bin.install "godharness"
      end
    end
  end
end
