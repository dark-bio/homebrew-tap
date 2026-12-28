# Release template filled with the version and downloaded artifact digests.
class ArkCliDev < Formula
  desc "Command line interface to Ark enclaves"
  homepage "https://dark.bio"
  version "0.6.1-dev.69"
  license "BSD-3-Clause"

  depends_on :macos
  conflicts_with "ark-cli", because: "both install the ark command"

  on_arm do
    url "https://github.com/dark-bio/cli/releases/download/v0.6.1-dev.69/ark-0.6.1-dev.69-macos-arm64", using: :nounzip
    sha256 "c6f7f72c76c05dfea905b80b9fad650bac77baafcbe8b4b3f5c7e383bb6f3274"
  end

  on_intel do
    url "https://github.com/dark-bio/cli/releases/download/v0.6.1-dev.69/ark-0.6.1-dev.69-macos-amd64", using: :nounzip
    sha256 "83125a3e064b9488ea48427fa9315f31e5fb6e464bdfb3fb0b924d557c547d85"
  end

  resource "licenses" do
    url "https://github.com/dark-bio/cli/releases/download/v0.6.1-dev.69/LICENSES.txt", using: :nounzip
    sha256 "eef41ea07dec7d82045f06a53d44d020d113682d185435300d72d976571de97b"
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
