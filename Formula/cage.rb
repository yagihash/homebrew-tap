class Cage < Formula
  desc "Harness that runs coding agents in a sandbox, each as a GitHub App of its own"
  homepage "https://github.com/yagihash/cage"
  url "https://github.com/yagihash/cage/releases/download/v0.13.1/cage_0.13.1_source.tar.gz"
  sha256 "14630bae8c2f9b4139ace8e232f6dfa6cb73945aebfc3e1193ba33480e9ce1c9"
  license "MIT"
  head "https://github.com/yagihash/cage.git", branch: "main"

  depends_on "go" => :build
  depends_on :macos

  def install
    # As scripts/build-release-archives.sh builds the release archive: one Go binary, git-remote-cage as a link to it
    # (cage acts as the remote helper by that name, ADR-016), and cage-se (Swift, the Secure Enclave helper) beside
    # cage, where cage looks for it first.
    ENV["CGO_ENABLED"] = "0"
    go_ldflags = "-X github.com/yagihash/cage/internal/cli.Version=#{version}"
    system "go", "build", *std_go_args(output: bin/"cage", ldflags: go_ldflags), "./cmd/cage"
    bin.install_symlink "cage" => "git-remote-cage"
    system "swiftc", "-O", "-target", "arm64-apple-macos14", "se/cage-se.swift", "-o", bin/"cage-se"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cage version")

    # By the name git-remote-cage, cage is the remote helper: it refuses a URL that is not a GitHub repository.
    output = shell_output("#{bin}/git-remote-cage origin https://example.com/x 2>&1", 2)
    assert_match "is not a GitHub repository URL", output

    assert_predicate bin/"cage-se", :executable?
  end
end
