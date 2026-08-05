class Tmptxt < Formula
  desc "Minimal auto-saving terminal scratchpad (Rust)"
  homepage "https://github.com/studentiz/tmptxt"
  url "https://github.com/studentiz/tmptxt/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "97e4193cf2cc4ea0f0a11c5e6168ed48161d69501fbe08d168ba3d7d36420a64"
  version "0.1.0"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
  end

  test do
    assert_match "tmptxt", shell_output("#{bin}/tmptxt --version")
  end
end
