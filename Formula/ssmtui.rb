class Ssmtui < Formula
  desc "Terminal UI for AWS SSM Parameter Store"
  homepage "https://github.com/suraj16thjan/ssmtui"
  url "https://github.com/suraj16thjan/ssmtui/archive/refs/tags/v1.0.4.tar.gz"
  sha256 "238698c07ec4e2a910386844d32bce8cf1ced71a85b1f90730d1e067953169c1"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "ssmtui", shell_output("#{bin}/ssmtui --help 2>&1", 2)
  end
end
