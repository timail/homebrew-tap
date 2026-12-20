class WarcraftSound < Formula
  desc "Babylon Mode Warcraft III completion sounds for coding agents (zero daemons)"
  homepage "https://timail.github.io/warcraft-research-complete/"
  url "https://github.com/timail/warcraft-research-complete/archive/refs/tags/v2.2.0.tar.gz"
  sha256 "8c02eae421813980cde356bb3fab766426e6f986f8f20b3b5714325a2b64b402"
  license "MIT"

  depends_on "python@3.13"

  def install
    libexec.install "plugin.json", "hooks.json", "README.md", "LICENSE", "assets", "scripts", "skills", "adapters"
    py = formula_opt_bin("python@3.13")/"python3.13"
    (bin/"warcraft-sound").write <<~SH
      #!/bin/sh
      PATH="/opt/homebrew/bin:/usr/local/bin:$HOME/.bun/bin:$PATH"
      export PATH
      exec "#{py}" "#{libexec}/scripts/wrc_cli.py" "$@"
    SH
    chmod 0755, bin/"warcraft-sound"
  end

  def caveats
    <<~EOS
      Run one-time setup to download Babylon Mode audio clips and wire your coding agents:
        warcraft-sound install

      Optional: also silence T3 Code's built-in chime (coverage-gated):
        warcraft-sound install --mute-t3

      Try it immediately or diagnose your setup:
        warcraft-sound test
        warcraft-sound doctor
    EOS
  end

  test do
    assert_match "Usage: warcraft-sound", shell_output("#{bin}/warcraft-sound --help")
    assert_match "2.2.0", shell_output("#{bin}/warcraft-sound --version")
    assert_match "Research complete", shell_output("#{bin}/warcraft-sound list")
  end
end
