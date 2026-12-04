# Updated automatically by .github/workflows/update.yml from the latest release.
class AiSessionsDashboard < Formula
  desc "Token usage, context size and cost of Claude Code and Codex sessions"
  homepage "https://github.com/artur-faizov/AI-sessions-dashboard"
  version "3.3.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/artur-faizov/AI-sessions-dashboard/releases/download/v3.3.0/dashboard-mac-darwin"
      sha256 "7a391d359aa99eb83d6615f68817653404e8a8d28f2e4d7a37c092667f332174"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/artur-faizov/AI-sessions-dashboard/releases/download/v3.3.0/dashboard-lin-x64"
      sha256 "77e47ea026d6ed38db6876e78c409188bcbf908548d58f8eca6b9e6c9d317249"
    end
    on_arm do
      url "https://github.com/artur-faizov/AI-sessions-dashboard/releases/download/v3.3.0/dashboard-lin-arm64"
      sha256 "b5393a3b4be2318787290216554097c61c11bdbbd7990825f7e1b2e326adcfb7"
    end
  end

  def install
    bin.install Dir["dashboard-*"].first => "ai-sessions-dashboard"
  end

  test do
    assert_predicate bin/"ai-sessions-dashboard", :executable?
  end
end
