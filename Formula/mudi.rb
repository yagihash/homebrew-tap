class Mudi < Formula
  desc "TUI to list GitHub issues and hand one to Claude Code in a herdr worktree"
  homepage "https://github.com/yagihash/mudi"
  # url and sha256 are rewritten by the bump-tap job of yagihash/mudi's tagpr.yml on each release.
  url "https://github.com/yagihash/mudi/releases/download/v0.12.1/mudi_0.12.1_source.tar.gz"
  sha256 "9726ceb2f01c4a6fee8f76a4d31aa83b5af835ff97c4d41fc48b2f26cc23c483"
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
