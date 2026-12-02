class Ao3 < Formula
  desc "Native Swift 6 command-line interface for Archive of Our Own (AO3)"
  homepage "https://github.com/ata-tr53/ao3-cli"
  url "https://github.com/ata-tr53/ao3-cli/releases/download/v0.1.0/ao3-0.1.0-macos-arm64.tar.gz"
  sha256 "d04771270ab9fda5a84655e3c7ad3cc1a98b344728c934a5d881c82414510c0b"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "ao3"
    generate_completions_from_executable(bin/"ao3", "--generate-completion-script")
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/ao3 --version")
  end
end
