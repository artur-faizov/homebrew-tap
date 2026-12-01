# Updated automatically by .github/workflows/update.yml from the latest release.
class AiSessionsDashboard < Formula
  desc "Token usage, context size and cost of Claude Code and Codex sessions"
  homepage "https://github.com/artur-faizov/AI-sessions-dashboard"
  version "3.2.6"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/artur-faizov/AI-sessions-dashboard/releases/download/v3.2.6/dashboard-mac-darwin"
      sha256 "f6f73fc532fda12d98a927f83eab6fbd8508f8719a6e5ba03f59e4c51a0c9940"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/artur-faizov/AI-sessions-dashboard/releases/download/v3.2.6/dashboard-lin-x64"
      sha256 "fcf24592034949ce55853cc07076ef776652d85be874a83f8c6efb3404d18698"
    end
    on_arm do
      url "https://github.com/artur-faizov/AI-sessions-dashboard/releases/download/v3.2.6/dashboard-lin-arm64"
      sha256 "92df6a831607314e72a87cbfde11d15bd71543eae4cd5534cd24a662088a6cfd"
    end
  end

  def install
    bin.install Dir["dashboard-*"].first => "ai-sessions-dashboard"
  end

  test do
    assert_predicate bin/"ai-sessions-dashboard", :executable?
  end
end
