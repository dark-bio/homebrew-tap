# Release template filled with the version and downloaded artifact digests.
class ArkCliDev < Formula
  desc "Command line interface to Ark enclaves"
  homepage "https://dark.bio"
  version "0.6.1-dev.72"
  license "BSD-3-Clause"

  depends_on :macos
  conflicts_with "ark-cli", because: "both install the ark command"

  on_arm do
    url "https://github.com/dark-bio/cli/releases/download/v0.6.1-dev.72/ark-0.6.1-dev.72-macos-arm64", using: :nounzip
    sha256 "941452bc70a9f560aee486b97524a7752722b9bd56c1ed663cefb79b571b8cf9"
  end

  on_intel do
    url "https://github.com/dark-bio/cli/releases/download/v0.6.1-dev.72/ark-0.6.1-dev.72-macos-amd64", using: :nounzip
    sha256 "0abf301e1609a19f1d3eff838d3e1b61223e996e137cddf721110f6e4d247c26"
  end

  resource "licenses" do
    url "https://github.com/dark-bio/cli/releases/download/v0.6.1-dev.72/LICENSES.txt", using: :nounzip
    sha256 "feb0a15775e8758280952c0c3f06d3e431319c2b5777619f706acc06a18902a3"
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
