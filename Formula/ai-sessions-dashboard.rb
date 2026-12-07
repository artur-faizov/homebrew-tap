# Updated automatically by .github/workflows/update.yml from the latest release.
class AiSessionsDashboard < Formula
  desc "Token usage, context size and cost of Claude Code and Codex sessions"
  homepage "https://github.com/artur-faizov/AI-sessions-dashboard"
  version "3.4.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/artur-faizov/AI-sessions-dashboard/releases/download/v3.4.0/dashboard-mac-darwin"
      sha256 "1c4502e55cc99ac32c344b78519e1883f1acbb10c94a75518db6a0ae20ef9a58"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/artur-faizov/AI-sessions-dashboard/releases/download/v3.4.0/dashboard-lin-x64"
      sha256 "9f68f3d4a030699798444503e771938b9275619b27929d28e820bd77f8120254"
    end
    on_arm do
      url "https://github.com/artur-faizov/AI-sessions-dashboard/releases/download/v3.4.0/dashboard-lin-arm64"
      sha256 "c9aa9aece2f8e11c95ca99fb7cbe6455033e87ac1f6837c0eb3df86d5aad405f"
    end
  end

  def install
    bin.install Dir["dashboard-*"].first => "ai-sessions-dashboard"
  end

  test do
    assert_predicate bin/"ai-sessions-dashboard", :executable?
  end
end
