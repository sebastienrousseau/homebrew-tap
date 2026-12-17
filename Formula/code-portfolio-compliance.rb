class CodePortfolioCompliance < Formula
  include Language::Python::Shebang

  desc "Audit repositories against the portfolio compliance matrix"
  homepage "https://github.com/sebastienrousseau/code-portfolio-compliance"
  url "https://github.com/sebastienrousseau/code-portfolio-compliance/releases/download/v0.0.6/code-portfolio-compliance-0.0.6-unix.tar.gz"
  sha256 "59ff56040333880dc0e24f24a4cab9ffcd281950c671ef42ea09877a981e5a5b"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "python@3.15"

  def install
    rewrite_shebang detected_python_shebang, "bin/audit-compliance"
    bin.install "bin/audit-compliance"
  end

  test do
    assert_match "--root ROOT", shell_output("#{bin}/audit-compliance --help")
  end
end
