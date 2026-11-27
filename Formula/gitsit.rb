class Gitsit < Formula
  desc "Intent-driven Git workflows in a native terminal interface"
  homepage "https://github.com/habibieebhy/gitappho"
  version "0.1.0-beta.3"
  depends_on :macos
  on_arm do
    url "https://github.com/habibieebhy/gitappho/releases/download/v0.1.0-beta.3/gitsit-v0.1.0-beta.3-darwin-arm64.tar.gz"
    sha256 "894b246be9d2b862e59d7987d686874f406b95f20866cec20d6ae2e2bf0728aa"
  end
  on_intel do
    url "https://github.com/habibieebhy/gitappho/releases/download/v0.1.0-beta.3/gitsit-v0.1.0-beta.3-darwin-x64.tar.gz"
    sha256 "22ccfad1d927ef812e7a8815ed0de2ebac860755b562147c2b1a7983ee48635f"
  end
  depends_on "python@3.13"
  depends_on "git"
  depends_on "gh"
  depends_on "gitleaks"
  def install
    odie "Requires macOS 15.8 or later" if MacOS.version < "15.8"
    libexec.install Dir["*"]
    (bin/"gitsit").write <<~SH
      #!/bin/sh
      exec "#{Formula["python@3.13"].opt_bin}/python3.13" "#{libexec}/launch.py" "$@"
    SH
    chmod 0755, bin/"gitsit"
  end
  test do
    assert_match "GitSit Studio 0.1.0b3", shell_output("#{bin}/gitsit --version")
    assert_match "reachable", shell_output("#{bin}/gitsit --graph-check")
  end
end
