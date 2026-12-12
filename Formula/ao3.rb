class Ao3 < Formula
  desc "Unofficial Native Swift 6 command-line interface for Archive of Our Own (AO3)"
  homepage "https://github.com/ata-tr53/ao3-cli"
  url "https://github.com/ata-tr53/ao3-cli/releases/download/v0.2.0/ao3-0.2.0-macos-arm64.tar.gz"
  sha256 "b93ee2502dde581d963d1cfa5d64d07ab78ba46f5117de75431b8bde5f286e2f"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "ao3"
    generate_completions_from_executable(bin/"ao3", "--generate-completion-script")
  end

  test do
    assert_match "0.2.0", shell_output("#{bin}/ao3 --version")
  end
end
