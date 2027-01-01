# Written by OneVault's apps/cli/publish.mjs. Edits here are lost at the next release.
class Qw < Formula
  desc "QuietWing Passwords in the terminal: read secrets and pass them to commands"
  homepage "https://obedworks.com/support/quietwing/command-line/"
  url "https://github.com/jamisonhill/homebrew-tap/releases/download/qw-0.3.0/qw-0.3.0.tar.gz"
  sha256 "d3cf8a6e02ed1b0fab3408e2c5b70180d4b0209cd17df2c1e0f02a6de59d3eb6"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"qw").write <<~SH
      #!/bin/sh
      exec "#{formula_opt_bin("node")}/node" "#{libexec}/index.js" "$@"
    SH
  end

  test do
    assert_match "qw #{version}", shell_output("#{bin}/qw version")
  end
end
