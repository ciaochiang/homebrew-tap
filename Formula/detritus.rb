# The Homebrew formula for the detritus command-line tool. scripts/release.sh fills in VERSION and SHA256
# and pushes it to the public tap (ciaochiang/homebrew-tap, Formula/detritus.rb) when a release is
# published; don't edit it there.
class Detritus < Formula
  desc "Frees up space developer tools leave behind, with the Detritus app's rules"
  homepage "https://detritusapp.com"
  url "https://github.com/ciaochiang/detritus-releases/releases/download/v0.6.0/detritus-0.6.0.tar.gz"
  sha256 "a32d435a7d3eea72cd1b2f6b0e08d573288b40c16dcaf9b91b76c575bbbf3dc3"

  depends_on macos: :sequoia

  def install
    # The tool finds its text in the bundle next to it, also through the link in bin.
    libexec.install "detritus", "DetritusCore_DetritusCore.bundle"
    bin.install_symlink libexec/"detritus"
    # The short name, for typing: det scan.
    bin.install_symlink libexec/"detritus" => "det"
  end

  test do
    assert_equal "detritus #{version}", shell_output("#{bin}/detritus --version").strip
    assert_equal "detritus #{version}", shell_output("#{bin}/det --version").strip
  end
end
