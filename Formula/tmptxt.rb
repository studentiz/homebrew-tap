class Tmptxt < Formula
  desc "Minimal auto-saving terminal scratchpad (Rust)"
  homepage "https://github.com/studentiz/tmptxt"
  url "https://github.com/studentiz/tmptxt/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "0ba51a48388b22e0215482068881a3a543a0446c3739813d2ede546dd4a5a1f8"
  version "0.2.1"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
  end

  test do
    assert_equal "tmptxt #{version}", shell_output("#{bin}/tmptxt --version").strip
  end
end
