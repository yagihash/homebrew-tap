class Mudi < Formula
  desc "TUI to list GitHub issues and hand one to Claude Code in a herdr worktree"
  homepage "https://github.com/yagihash/mudi"
  # url and sha256 are rewritten by the bump-tap job of yagihash/mudi's tagpr.yml on each release.
  url "https://github.com/yagihash/mudi/releases/download/v0.12.0/mudi_0.12.0_source.tar.gz"
  sha256 "861ea21f3b010b08300e0e4453904c7ed8032939a28c1bd341b28a25535ce3e8"
  license "MIT"
  head "https://github.com/yagihash/mudi.git", branch: "main"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-X main.versionStamp=#{version}"), "./cmd/mudi"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mudi version")
  end
end
