class Mudi < Formula
  desc "TUI to list GitHub issues and hand one to Claude Code in a herdr worktree"
  homepage "https://github.com/yagihash/mudi"
  # url and sha256 are rewritten by the bump-tap job of yagihash/mudi's tagpr.yml on each release.
  url "https://github.com/yagihash/mudi/releases/download/v0.1.0/mudi_0.1.0_source.tar.gz"
  sha256 "66a583b1e8e349e58adfb38bb917fafbc287ba5ebe1c27c18eeac94895c12962"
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
