class Morph < Formula
  desc "Behavioral version control for AI-assisted development"
  homepage "https://github.com/r/morph"
  version "0.50.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/r/morph/releases/download/v0.50.1/morph-aarch64-apple-darwin.tar.gz"
      sha256 "0f43841096c17503378d1291e83e995b78fdaca323f3e94e6f73994527267778"
    else
      odie "morph does not currently ship Intel macOS binaries; install from source via 'cargo install --path morph-cli && cargo install --path morph-mcp'."
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/r/morph/releases/download/v0.50.1/morph-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "71a410cbb6c846eb0aff732b02fecb7ab4f3929a971eb1b7d6a3d63ba357df16"
    else
      url "https://github.com/r/morph/releases/download/v0.50.1/morph-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c50dc299b2116912180a61bae09644d6690b2c07bb90f8e602243b55f9f3d072"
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
