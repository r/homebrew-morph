class Morph < Formula
  desc "Behavioral version control for AI-assisted development"
  homepage "https://github.com/r/morph"
  version "0.50.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/r/morph/releases/download/v0.50.3/morph-aarch64-apple-darwin.tar.gz"
      sha256 "c87f7884212384d0671e8e56c52f1a47b8a63d6bc3efef58a84961f3bc7f7730"
    else
      odie "morph does not currently ship Intel macOS binaries; install from source via 'cargo install --path morph-cli && cargo install --path morph-mcp'."
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/r/morph/releases/download/v0.50.3/morph-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a791c77e011ddf5ef021536e3b5bafa9827d44b6c85d734b1c848eefa500ac0b"
    else
      url "https://github.com/r/morph/releases/download/v0.50.3/morph-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "52b677bb757a37bb58d2ec5cf971303a1773e92f325f952450940775a4528ba1"
    end
  end

  head "https://github.com/r/morph.git", branch: "main"

  def install
    bin.install "morph", "morph-mcp"
  end

  test do
    version_line = shell_output("#{bin}/morph --version")
    assert_match "morph #{version}", version_line
    assert_match "morph-mcp #{version}",
      shell_output("#{bin}/morph-mcp --version")

    # `morph version --json` is a documented contract
    # exercised by the upstream release pipeline. If this
    # round-trips on the user's machine the tarball was
    # not corrupted in transit.
    json = shell_output("#{bin}/morph version --json")
    assert_match version.to_s, json
    assert_match "supported_repo_versions", json
  end
end
