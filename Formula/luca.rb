class Luca < Formula
  desc "Command-line tool to construct LUCA for Xcode project"
  homepage "https://github.com/Kyome22/LUCA"
  url "https://github.com/Kyome22/LUCA/archive/refs/tags/3.3.0.tar.gz"
  sha256 "5c044a6bcd3aeb17f928d8cfe5a91ad235c35c792fd5edf7bb6d048838d2fa0d"
  license "MIT"
  head "https://github.com/Kyome22/LUCA.git", branch: "main"

  bottle do
    root_url "https://github.com/Kyome22/LUCA/releases/download/3.3.0"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "a01dd4a5a5f528e2a0a39041e72e0d63340f80d15844f37f07227eca721ef991"
  end

  depends_on xcode: ["26.0", :build]

  uses_from_macos "swift" => :build

  def install
    args = if OS.mac?
      ["--disable-sandbox"]
    else
      ["--static-swift-stdlib"]
    end
    system "swift", "build", *args, "--configuration", "release"
    libexec.install ".build/release/luca"
    libexec.install ".build/release/LUCA_LUCAKit.bundle"
    libexec.install ".build/release/XcodeGen_XcodeGenKit.bundle"
    bin.install_symlink libexec/"luca"
  end

  test do
    system "false"
  end
end
