class ForestWalk < Formula
  desc "Pseudo-3D forest walk for the terminal, with Herdr agent balloons"
  homepage "https://github.com/davidivab/forest-walk"
  url "https://github.com/davidivab/forest-walk/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "dddedd5be360cbe3daa0f4b71267d6cae662445a5a10c382d881c4298fc6e33a"
  license "MIT"

  depends_on "python@3.15"

  def install
    libexec.install "forest_walk.py"
    (bin/"forest-walk").write <<~SH
      #!/bin/bash
      exec "#{formula_opt_bin("python@3.15")}/python3.15" "#{libexec}/forest_walk.py" "$@"
    SH
  end

  test do
    assert_match "pseudo-3D walk", shell_output("#{bin}/forest-walk --help")
    assert_match version.to_s, shell_output("#{bin}/forest-walk --version")
    assert_match "unknown option", shell_output("#{bin}/forest-walk --nope 2>&1", 1)
  end
end
