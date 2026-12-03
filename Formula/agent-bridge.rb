# SPDX-License-Identifier: AGPL-3.0-or-later
# Written by agent-bridge's tools/release.sh for v0.14.1: edit that script, not this file.
class AgentBridge < Formula
  desc "Link coding agents across your machines over SSH: builds, code, messages"
  homepage "https://github.com/cruxbitlabs/agent-bridge"
  url "https://github.com/cruxbitlabs/agent-bridge/releases/download/v0.14.1/agent-bridge-0.14.1.tar.gz"
  sha256 "f24e67bd1937f8a9bed129e1fe2b678cebe7927613c9bb41ba05bd0bd06e4102"
  license "AGPL-3.0-or-later"

  depends_on "jq"

  def install
    libexec.install Dir["*"], ".claude-plugin"
    bin.write_exec_script libexec/"bin/agent-bridge"
  end

  def caveats
    <<~EOS
      Run `agent-bridge setup` to wire agent-bridge into the agent CLIs on this machine
      (Claude Code, Codex, Gemini CLI, Grok Build, Antigravity): it asks once for each.
      Then `agent-bridge pair` links this machine with another (docs: https://cruxbitlabs.github.io/agent-bridge/).
    EOS
  end

  test do
    assert_match "agent-bridge #{version}", shell_output("#{bin}/agent-bridge version")
  end
end
