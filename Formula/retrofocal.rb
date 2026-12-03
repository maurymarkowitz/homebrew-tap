class Retrofocal < Formula
  desc "RetroFOCAL interpreter for classic FOCAL programs"
  homepage "https://github.com/maurymarkowitz/RetroFOCAL"
  url "https://github.com/maurymarkowitz/RetroFOCAL/archive/refs/tags/v.2.0.3.tar.gz"
  sha256 "189023925f58779fc22b0c612784fadbec26071d48f8f923ecdbbcb86081e36d"
  license "GPL-2.0-or-later"

  depends_on "flex" => :build
  depends_on "bison" => :build

  def install
    system "make", "clean"
    system "make"
    bin.install "retrofocal"

    pkgshare.install "README.md"
    pkgshare.install "examples"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/retrofocal --help")
    (testpath/"hello.fc").write("1.00 TYPE \"Hello\"\n1.10 STOP\n")
    output = shell_output("#{bin}/retrofocal #{testpath}/hello.fc")
    assert_match "Hello", output
  end
end
