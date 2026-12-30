class Hitl < Formula
  desc "Agent plans, questions and results, answered by a person in one window on the Mac"
  homepage "https://github.com/nextster/hitl-releases"
  url "https://github.com/nextster/hitl-releases/releases/download/v0.2.3/hitl-0.2.3.tar.gz"
  sha256 "974ce9037c0f79cf8d8b2f6f4fa55ed3e8c3e441a58967169e35bbbbeb57fcb8"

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
    assert_match "hitl 0.2.3", shell_output("#{bin}/hitl --version")
  end
end
