class Godharness < Formula
  desc "Agent-context and documentation-governance framework"
  homepage "https://github.com/tomerwave/godharness"
  version "0.1.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tomerwave/godharness/releases/download/v0.1.10/godharness-aarch64-apple-darwin.tar.gz"
      sha256 "553cb4a7f01a7ab22253cca1a7a87e24f14a06c5b6dccf2617bfa95b93d749b6"

      define_method(:install) do
        bin.install "godharness"
      end
    end

    if Hardware::CPU.intel?
      url "https://github.com/tomerwave/godharness/releases/download/v0.1.10/godharness-x86_64-apple-darwin.tar.gz"
      sha256 "174b17dcf254a0410882d7171ca6219e32133e8ffe7523c56069dc6ef3786647"

      define_method(:install) do
        bin.install "godharness"
      end
    end
  end
end
