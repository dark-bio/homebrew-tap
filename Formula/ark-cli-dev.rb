# Release template filled with the version and downloaded artifact digests.
class ArkCliDev < Formula
  desc "Command line interface to Ark enclaves"
  homepage "https://dark.bio"
  version "0.6.0-dev.65"
  license "BSD-3-Clause"

  depends_on :macos
  conflicts_with "ark-cli", because: "both install the ark command"

  on_arm do
    url "https://github.com/dark-bio/cli/releases/download/v0.6.0-dev.65/ark-0.6.0-dev.65-macos-arm64", using: :nounzip
    sha256 "b674d05532dba0fd38505925644df38b0b3469c82950d9495c0fabc8c172be05"
  end

  on_intel do
    url "https://github.com/dark-bio/cli/releases/download/v0.6.0-dev.65/ark-0.6.0-dev.65-macos-amd64", using: :nounzip
    sha256 "185fdbfdbc469c1f841f6eac8816b738f36f1bc618f129efa579ae6c11ff3e5f"
  end

  resource "licenses" do
    url "https://github.com/dark-bio/cli/releases/download/v0.6.0-dev.65/LICENSES.txt", using: :nounzip
    sha256 "2de33f7352cc7b04800c8c9dd46242354704be4c553025984b829deb93990336"
  end

  # Keep the command name stable and retain dependency notices beside the package.
  def install
    bin.install Dir["ark-#{version}-macos-*"].fetch(0) => "ark"
    chmod 0755, bin/"ark"
    generate_completions_from_executable(bin/"ark", "completions")
    resource("licenses").stage { pkgshare.install "LICENSES.txt" }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ark --version")
  end
end
