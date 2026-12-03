class Morph < Formula
  desc "Behavioral version control for AI-assisted development"
  homepage "https://github.com/r/morph"
  version "0.50.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/r/morph/releases/download/v0.50.2/morph-aarch64-apple-darwin.tar.gz"
      sha256 "9696b03afc411ddb08da53c34eb4be7d8ad566121c8497eb7720256ff7ed15d1"
    else
      odie "morph does not currently ship Intel macOS binaries; install from source via 'cargo install --path morph-cli && cargo install --path morph-mcp'."
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/r/morph/releases/download/v0.50.2/morph-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4b63d00379153d520ded57e4a4ba665935dd1c51db248c95acc2b6f86c37df17"
    else
      url "https://github.com/r/morph/releases/download/v0.50.2/morph-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4c95e1f39e89bb97506499ca1af4fa88f936dff14e807e7067ce5ae4fff69472"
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
