class Morph < Formula
  desc "Behavioral version control for AI-assisted development"
  homepage "https://github.com/r/morph"
  version "0.49.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/r/morph/releases/download/v0.49.1/morph-aarch64-apple-darwin.tar.gz"
      sha256 "e43a4217bc9e8b85c22bad4d68fc7e8bd36d188a4339c5139bab5b7aef2a307b"
    else
      odie "morph does not currently ship Intel macOS binaries; install from source via 'cargo install --path morph-cli && cargo install --path morph-mcp'."
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/r/morph/releases/download/v0.49.1/morph-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "82fa4cb4fd42bf058439c2eb93e29221e9af048a4b881368d86f4e856c75559e"
    else
      url "https://github.com/r/morph/releases/download/v0.49.1/morph-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5a7828777192ec51b100fec6c1eb37af58c97510986f8d4d3d7e895cba5b95d"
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
