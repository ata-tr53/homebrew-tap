class Ao3 < Formula
  desc "Native Swift 6 command-line interface for Archive of Our Own (AO3)"
  homepage "https://github.com/ata-tr53/ao3-cli"
  url "https://github.com/ata-tr53/ao3-cli/releases/download/v0.1.1/ao3-0.1.1-macos-arm64.tar.gz"
  sha256 "044c8397b992b1544bc559321df27f56838271a85092406206ffb89e45c34339"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "ao3"
    generate_completions_from_executable(bin/"ao3", "--generate-completion-script")
  end

  test do
    assert_match "0.1.1", shell_output("#{bin}/ao3 --version")
  end
end
