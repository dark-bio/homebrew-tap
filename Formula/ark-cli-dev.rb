# Release template filled with the version and downloaded artifact digests.
class ArkCliDev < Formula
  desc "Command line interface to Ark enclaves"
  homepage "https://dark.bio"
  version "0.6.1-dev.71"
  license "BSD-3-Clause"

  depends_on :macos
  conflicts_with "ark-cli", because: "both install the ark command"

  on_arm do
    url "https://github.com/dark-bio/cli/releases/download/v0.6.1-dev.71/ark-0.6.1-dev.71-macos-arm64", using: :nounzip
    sha256 "0e8ee512ae530ebf199e301436934a0b35ff02fd0898abd29646d8fb303d0c24"
  end

  on_intel do
    url "https://github.com/dark-bio/cli/releases/download/v0.6.1-dev.71/ark-0.6.1-dev.71-macos-amd64", using: :nounzip
    sha256 "13ff53c9924747313e20c6026168f208d78eea783afe10d40343ffed44f1ee7a"
  end

  resource "licenses" do
    url "https://github.com/dark-bio/cli/releases/download/v0.6.1-dev.71/LICENSES.txt", using: :nounzip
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
