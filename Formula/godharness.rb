class Godharness < Formula
  desc "Agent-context and documentation-governance framework"
  homepage "https://github.com/tomerwave/godharness"
  version "0.1.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tomerwave/godharness/releases/download/v0.1.13/godharness-aarch64-apple-darwin.tar.gz"
      sha256 "3330639ed80b09e2797138cc00a6963a5a759e502d797e3ba4bb0a21d9cad896"

      define_method(:install) do
        bin.install "godharness"
      end
    end

    if Hardware::CPU.intel?
      url "https://github.com/tomerwave/godharness/releases/download/v0.1.13/godharness-x86_64-apple-darwin.tar.gz"
      sha256 "25f4769e3ca8b5439faa8e2ac6d3a05f1d1eb1274be8fa47d643409afd9ffd33"

      define_method(:install) do
        bin.install "godharness"
      end
    end
  end
end
