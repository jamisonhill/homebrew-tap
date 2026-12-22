# Written by OneVault's apps/cli/publish.mjs. Edits here are lost at the next release.
class Qw < Formula
  desc "QuietWing Passwords in the terminal: read secrets and pass them to commands"
  homepage "https://obedworks.com/support/quietwing/command-line/"
  url "https://github.com/jamisonhill/homebrew-tap/releases/download/qw-0.2.0/qw-0.2.0.tar.gz"
  sha256 "ec83cec8e6e01efa5994cc799d22707a9c778815aeb737e71e5d34f8c493f9bd"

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
