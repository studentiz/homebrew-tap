class Tmptxt < Formula
  desc "Minimal auto-saving terminal scratchpad (Rust)"
  homepage "https://github.com/studentiz/tmptxt"
  url "https://github.com/studentiz/tmptxt/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "ba0019d2ddad73c574f913d3ba061b4302464bcd8521a2d85197035e1d85746d"
  version "0.2.0"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
  end

  test do
    assert_match "tmptxt", shell_output("#{bin}/tmptxt --version")
  end
end
