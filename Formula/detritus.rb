# The Homebrew formula for the detritus command-line tool. scripts/release.sh fills in VERSION and SHA256
# and pushes it to the public tap (ciaochiang/homebrew-tap, Formula/detritus.rb) when a release is
# published; don't edit it there.
class Detritus < Formula
  desc "Frees up space developer tools leave behind, with the Detritus app's rules"
  homepage "https://detritusapp.com"
  url "https://github.com/ciaochiang/detritus-releases/releases/download/v0.3.0/detritus-0.3.0.tar.gz"
  sha256 "173a6603aa3b6e4ce9e379c69eaedd192b71a9e4aba5c57a75efffd0b4b84cc5"

  depends_on macos: :sequoia

  def install
    # The tool finds its text in the bundle next to it, also through the link in bin.
    libexec.install "detritus", "DetritusCore_DetritusCore.bundle"
    bin.install_symlink libexec/"detritus"
  end

  test do
    assert_equal "detritus #{version}", shell_output("#{bin}/detritus --version").strip
  end
end
