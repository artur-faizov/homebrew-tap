# Updated automatically by .github/workflows/update.yml from the latest release.
class AiSessionsDashboard < Formula
  desc "Token usage, context size and cost of Claude Code and Codex sessions"
  homepage "https://github.com/artur-faizov/AI-sessions-dashboard"
  version "3.4.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/artur-faizov/AI-sessions-dashboard/releases/download/v3.4.3/dashboard-mac-darwin"
      sha256 "53c8eba390022b04b9f210e5f87fdb8158acbb4ca778b1c685c57ebaed280be8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/artur-faizov/AI-sessions-dashboard/releases/download/v3.4.3/dashboard-lin-x64"
      sha256 "bdd4213485c03b6f7ea6c13f2da9a9aa0a866365b01273e9bfd3225139091a46"
    end
    on_arm do
      url "https://github.com/artur-faizov/AI-sessions-dashboard/releases/download/v3.4.3/dashboard-lin-arm64"
      sha256 "d1c88ce662efae82ead3a094528393b63fddb83428f617db51381184417b65bf"
    end
  end

  def install
    bin.install Dir["dashboard-*"].first => "ai-sessions-dashboard"
  end

  test do
    assert_predicate bin/"ai-sessions-dashboard", :executable?
  end
end
