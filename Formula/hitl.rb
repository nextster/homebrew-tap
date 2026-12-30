class Hitl < Formula
  desc "Agent plans, questions and results, answered by a person in one window on the Mac"
  homepage "https://github.com/nextster/hitl-releases"
  url "https://github.com/nextster/hitl-releases/releases/download/v0.2.2/hitl-0.2.2.tar.gz"
  sha256 "d704a54d293935921d394fe30e32586b18900b157ef190a7a0d4f8548768b07f"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    libexec.install Dir["*"]
    (bin/"hitl").write <<~SH
      #!/bin/sh
      export HITL_ROOT="#{opt_libexec}"
      exec "#{opt_libexec}/hitl" "$@"
    SH
  end

  def caveats
    <<~EOS
      Once, with the name the verdicts call you by (--she for the feminine forms):
        hitl setup --name Никита
      It puts the skill hitl where Claude Code and Codex find it. Run it again after an upgrade.
    EOS
  end

  test do
    assert_match "hitl 0.2.2", shell_output("#{bin}/hitl --version")
  end
end
