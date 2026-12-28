# Release template filled with the version and downloaded artifact digests.
class ArkCliDev < Formula
  desc "Command line interface to Ark enclaves"
  homepage "https://dark.bio"
  version "0.6.1-dev.73"
  license "BSD-3-Clause"

  depends_on :macos
  conflicts_with "ark-cli", because: "both install the ark command"

  on_arm do
    url "https://github.com/dark-bio/cli/releases/download/v0.6.1-dev.73/ark-0.6.1-dev.73-macos-arm64", using: :nounzip
    sha256 "1eb355cf38e887b7ffe2fdfe54dfdc57b492187bebb724ec098cfe18b4f8074c"
  end

  on_intel do
    url "https://github.com/dark-bio/cli/releases/download/v0.6.1-dev.73/ark-0.6.1-dev.73-macos-amd64", using: :nounzip
    sha256 "d5f9f8310ac00b32cce61a38abb66783ae3067049af273888af38766e0121c59"
  end

  resource "licenses" do
    url "https://github.com/dark-bio/cli/releases/download/v0.6.1-dev.73/LICENSES.txt", using: :nounzip
    sha256 "b9b6097d6e27fb25baaba421cd5767cd3a3a74b8a1ed649fe30a3b4551e09d80"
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
