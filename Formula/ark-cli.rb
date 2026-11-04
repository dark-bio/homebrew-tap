# Release template filled with the version and downloaded artifact digests.
class ArkCli < Formula
  desc "Command line interface to Ark enclaves"
  homepage "https://dark.bio"
  version "0.6.0"
  license "BSD-3-Clause"

  depends_on :macos
  conflicts_with "ark-cli-dev", because: "both install the ark command"

  on_arm do
    url "https://github.com/dark-bio/cli/releases/download/v0.6.0/ark-0.6.0-macos-arm64", using: :nounzip
    sha256 "507b78516a3190eb717ebb2d37584e7d2f486656eaf555a6b64c003939ade14c"
  end

  on_intel do
    url "https://github.com/dark-bio/cli/releases/download/v0.6.0/ark-0.6.0-macos-amd64", using: :nounzip
    sha256 "acafdefa897ded758a7ec2f9d4460998b03938e73b362df03be4b94cf122bdeb"
  end

  resource "licenses" do
    url "https://github.com/dark-bio/cli/releases/download/v0.6.0/LICENSES.txt", using: :nounzip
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
