class Morph < Formula
  desc "Behavioral version control for AI-assisted development"
  homepage "https://github.com/r/morph"
  version "0.50.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/r/morph/releases/download/v0.50.0/morph-aarch64-apple-darwin.tar.gz"
      sha256 "2037f2978a7f838805b1065e16ffd9ce2bd1793101ac70cf3d5e07b566e4a698"
    else
      odie "morph does not currently ship Intel macOS binaries; install from source via 'cargo install --path morph-cli && cargo install --path morph-mcp'."
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/r/morph/releases/download/v0.50.0/morph-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0b1f3fc4fea7e21e8575a9e35f6e3f94e2544a0dd15d37a1971ee3283f3b2b93"
    else
      url "https://github.com/r/morph/releases/download/v0.50.0/morph-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3f8bef0fd1a04327d2271a1cc9efdd8f78bcdd687f494e49011a5e19cae1f3e2"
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
