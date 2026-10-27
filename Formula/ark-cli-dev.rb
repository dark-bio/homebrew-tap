# Release template filled with the version and downloaded artifact digests.
class ArkCliDev < Formula
  desc "Command line interface to Ark enclaves"
  homepage "https://dark.bio"
  version "0.5.1-dev.64"
  license "BSD-3-Clause"

  depends_on :macos
  conflicts_with "ark-cli", because: "both install the ark command"

  on_arm do
    url "https://github.com/dark-bio/cli/releases/download/v0.5.1-dev.64/ark-0.5.1-dev.64-macos-arm64", using: :nounzip
    sha256 "27a6139ce796d222c4b5e34cb6f2ab4d186f3f73ae2281ef4f019b72e1aab0cf"
  end

  on_intel do
    url "https://github.com/dark-bio/cli/releases/download/v0.5.1-dev.64/ark-0.5.1-dev.64-macos-amd64", using: :nounzip
    sha256 "7eefa33869a1e1c0e76916c4039af5461c65f3601fbbe81745f7353b1bffc410"
  end

  resource "licenses" do
    url "https://github.com/dark-bio/cli/releases/download/v0.5.1-dev.64/LICENSES.txt", using: :nounzip
    sha256 "d03449fd23fcc8e1896dfa570ca68e59689e368a7cee5626ec350acb68711a9d"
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
