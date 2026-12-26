class ZigCommitEmojis < Formula
  desc "Get the best suited emoji for git commits"
  homepage "https://github.com/GROOOOAAAARK/zig-commit-emojis"
  url "https://github.com/grooooaaaark/zig-commit-emojis/archive/refs/tags/0.5.0.tar.gz"
  sha256 "f9d96d9bdbd4417db62fc25aba1725ebe22bde387e479e90859f0f4523573691"
  license "MIT"

  depends_on "zig@0.16" => :build

  deny_network_access!

  def fetch
    system "zig", "build", "--fetch"
  end

  def install
    system "zig", "build", *std_zig_args
  end

  test do
    assert_match "USAGE:", shell_output("#{bin}/zig-commit-emoji --help")
  end
end
