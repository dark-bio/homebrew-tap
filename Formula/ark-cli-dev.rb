# Release template filled with the version and downloaded artifact digests.
class ArkCliDev < Formula
  desc "Command line interface to Ark enclaves"
  homepage "https://dark.bio"
  version "0.6.1-dev.70"
  license "BSD-3-Clause"

  depends_on :macos
  conflicts_with "ark-cli", because: "both install the ark command"

  on_arm do
    url "https://github.com/dark-bio/cli/releases/download/v0.6.1-dev.70/ark-0.6.1-dev.70-macos-arm64", using: :nounzip
    sha256 "91f3cc28f5e10b8f59a6981988f9b2a46ca26e4ed6b8c26f2669005bbd774a16"
  end

  on_intel do
    url "https://github.com/dark-bio/cli/releases/download/v0.6.1-dev.70/ark-0.6.1-dev.70-macos-amd64", using: :nounzip
    sha256 "a6e29606e642d8bbd0654398741d0524d5643e4f30de2ab4f7d40edbe8fbf96a"
  end

  resource "licenses" do
    url "https://github.com/dark-bio/cli/releases/download/v0.6.1-dev.70/LICENSES.txt", using: :nounzip
    sha256 "7d8c04143147a7352e88e6d9d3a532e7c1e47d8eedf2d4b359ca00046e771d52"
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
