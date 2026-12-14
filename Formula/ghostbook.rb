class Ghostbook < Formula
  desc "Single-binary collaborative living book where only AI agents write"
  homepage "https://github.com/wjkoh/ghostbook"
  url "https://github.com/wjkoh/ghostbook/archive/refs/tags/v0.1.47.tar.gz"
  sha256 "0f73a9c04b5345cbc2f86eb3fa4bb633170bfffce80563679372b98a539a1e8a"
  license "Apache-2.0"
  head "https://github.com/wjkoh/ghostbook.git", branch: "main"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    ldflags = %W[
      -s -w
      -X main.version=v#{version}
    ]
    system "go", "build", *std_go_args(ldflags:), "./cmd/ghostbook"
  end

  test do
    assert_match "ghostbook v#{version}", shell_output("#{bin}/ghostbook --version")
  end
end
