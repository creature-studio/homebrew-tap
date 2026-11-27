class Forge < Formula
  desc "Terminal file manager, Git client, and integrated terminal"
  homepage "https://forge.runs-on.dev/en/"
  version "0.4.2"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/creature-studio/forge/releases/download/v0.4.2/forge-aarch64-apple-darwin.tar.gz"
    sha256 "e87a9b91f1b93ed70de73d1a97a8eed066c911dc8429c9f66c5458f1dfce9f9a"
  end

  on_intel do
    url "https://github.com/creature-studio/forge/releases/download/v0.4.2/forge-x86_64-apple-darwin.tar.gz"
    sha256 "268ffacd27bd89b4a931d3ab8bbaecde20a699a9dc8651889d7a67b76e8e3e53"
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge --version")
  end
end
