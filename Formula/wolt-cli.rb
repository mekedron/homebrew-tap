# typed: false
# frozen_string_literal: true

class WoltCli < Formula
  desc "Unofficial community CLI for interacting with Wolt APIs"
  homepage "https://github.com/mekedron/wolt-cli"
  version "2.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/mekedron/wolt-cli/releases/download/v2.6.0/wolt_v2.6.0_darwin_amd64.tar.gz"
      sha256 "5763401ab0b504f46da1f3a9717f6e1834e36ffd16186f949d1aa96693166559"
    end
    if Hardware::CPU.arm?
      url "https://github.com/mekedron/wolt-cli/releases/download/v2.6.0/wolt_v2.6.0_darwin_arm64.tar.gz"
      sha256 "4a8048d6e31b1a9917051386fbe453135862c54e7d3b2fb0c48f8f3775280236"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/mekedron/wolt-cli/releases/download/v2.6.0/wolt_v2.6.0_linux_amd64.tar.gz"
      sha256 "9d46e9ab611b34e7e6cb817b8d0c67a07fa2ae9963f698e23efc3ae4f4c3db37"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/mekedron/wolt-cli/releases/download/v2.6.0/wolt_v2.6.0_linux_arm64.tar.gz"
      sha256 "bfd7f4645f6917cae09125e3c227bf12b6f754c4cda7251f2cec9a46524e8b5c"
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
