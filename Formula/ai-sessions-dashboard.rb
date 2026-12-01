# Updated automatically by .github/workflows/update.yml from the latest release.
class AiSessionsDashboard < Formula
  desc "Token usage, context size and cost of Claude Code and Codex sessions"
  homepage "https://github.com/artur-faizov/AI-sessions-dashboard"
  version "3.2.5"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/artur-faizov/AI-sessions-dashboard/releases/download/v3.2.5/dashboard-mac-darwin"
      sha256 "99b04f1d24e8aec8adc0df4bac5617768448df1ea4bbe4e6ba1a08a5c6b744f7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/artur-faizov/AI-sessions-dashboard/releases/download/v3.2.5/dashboard-lin-x64"
      sha256 "588caee77651fb569b40eb5dce9d90a298cf5cd538b2c8d27e46371e0d72ec33"
    end
    on_arm do
      url "https://github.com/artur-faizov/AI-sessions-dashboard/releases/download/v3.2.5/dashboard-lin-arm64"
      sha256 "a122a5e42dbb3d1a73dd8afa33c3a0e0f88dea86497e8f181e3ef563fd73cef3"
    end
  end

  def install
    bin.install Dir["dashboard-*"].first => "ai-sessions-dashboard"
  end

  test do
    assert_predicate bin/"ai-sessions-dashboard", :executable?
  end
end
