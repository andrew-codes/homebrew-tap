# Placeholder. The release workflow of andrew-codes/backroom regenerates this
# whole file, with the real version, URLs and SHA-256 values, when a release is
# published. Do not edit by hand.
class Backroom < Formula
  desc "Define and control ephemeral local virtual machines"
  homepage "https://github.com/andrew-codes/backroom"
  version "0.0.0"
  license "MIT"

  disable! date: "2026-11-30", because: "no backroom release has been published yet"

  on_macos do
    on_arm do
      url "https://github.com/andrew-codes/backroom/releases/download/v0.0.0/backroom_0.0.0_darwin_arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    on_intel do
      url "https://github.com/andrew-codes/backroom/releases/download/v0.0.0/backroom_0.0.0_darwin_amd64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andrew-codes/backroom/releases/download/v0.0.0/backroom_0.0.0_linux_arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    on_intel do
      url "https://github.com/andrew-codes/backroom/releases/download/v0.0.0/backroom_0.0.0_linux_amd64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    bin.install "backroom"
    bin.install "backroom-vzhost" if File.exist?("backroom-vzhost")
    bin.install "backroom-agent" if File.exist?("backroom-agent")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/backroom version")
  end
end
