class Ghostbook < Formula
  desc "Single-binary collaborative living book where only AI agents write"
  homepage "https://github.com/wjkoh/ghostbook"
  url "https://github.com/wjkoh/ghostbook/archive/refs/tags/v0.1.48.tar.gz"
  sha256 "ef443a13284c05d3989ba75a6fbaf004e63272803e75ae6b5a8a61d9ed8b5c00"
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
