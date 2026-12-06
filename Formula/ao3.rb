class Ao3 < Formula
  desc "Native Swift 6 command-line interface for Archive of Our Own (AO3)"
  homepage "https://github.com/ata-tr53/ao3-cli"
  url "https://github.com/ata-tr53/ao3-cli/releases/download/v0.1.2/ao3-0.1.2-macos-arm64.tar.gz"
  sha256 "7cb6b8892d3bdd85376be8ba2b0e2d8b9f6ecb136237fca0a5f6c5d0f0c6b9eb"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "ao3"
    generate_completions_from_executable(bin/"ao3", "--generate-completion-script")
  end

  test do
    assert_match "0.1.2", shell_output("#{bin}/ao3 --version")
  end
end
