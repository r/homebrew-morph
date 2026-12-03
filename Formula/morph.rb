class Morph < Formula
  desc "Behavioral version control for AI-assisted development"
  homepage "https://github.com/r/morph"
  version "0.50.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/r/morph/releases/download/v0.50.4/morph-aarch64-apple-darwin.tar.gz"
      sha256 "d91ffe5c83ab45d81989af4b8dbf9fb5fa33f71d0e18e872ca5eb2f2ac95775e"
    else
      odie "morph does not currently ship Intel macOS binaries; install from source via 'cargo install --path morph-cli && cargo install --path morph-mcp'."
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/r/morph/releases/download/v0.50.4/morph-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fa1879b0d99655f22931d3a9e6c6334f31c1084c012f13797692491744e7b694"
    else
      url "https://github.com/r/morph/releases/download/v0.50.4/morph-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dd3048305a0979c180300a3cbccd1a1e5608cc38aa7d4de9c30405daf086588e"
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
