# typed: false
# frozen_string_literal: true

class WoltCli < Formula
  desc "Unofficial community CLI for interacting with Wolt APIs"
  homepage "https://github.com/mekedron/wolt-cli"
  version "2.6.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/mekedron/wolt-cli/releases/download/v2.6.1/wolt_v2.6.1_darwin_amd64.tar.gz"
      sha256 "e3f6c4dfaef76b3896fc8974fd6e4b908158023afca5af0904b962a69d4a3531"
    end
    if Hardware::CPU.arm?
      url "https://github.com/mekedron/wolt-cli/releases/download/v2.6.1/wolt_v2.6.1_darwin_arm64.tar.gz"
      sha256 "30e5df4b547067bd44daf1bdfc3f90ab13e9a21c1d3cf086cfc660f43ebd4fc6"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/mekedron/wolt-cli/releases/download/v2.6.1/wolt_v2.6.1_linux_amd64.tar.gz"
      sha256 "7929d0c5db04081c858a9b869791afb1063e826ca806d291f70108866c34e732"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/mekedron/wolt-cli/releases/download/v2.6.1/wolt_v2.6.1_linux_arm64.tar.gz"
      sha256 "a903a58762aa1e45548fe74afa5d4bd4a061bd15cf1aaa5af648222b4743b16e"
    end
  end

  def install
    bin.install "wolt", "wolt-mcp"
  end

  test do
    output = shell_output("#{bin}/wolt --help")
    assert_match "wolt", output
    mcp_output = shell_output("#{bin}/wolt-mcp --version")
    assert_match version.to_s, mcp_output
  end
end
