# garrett, the agent of sentinels, for Homebrew on macOS and Linux.
#
# packaging/package-managers.py fills in the version and each bundle's SHA-256 for a release, and the release
# publishes the result to the project's tap:  brew install gary23w/sentinels/garrett
#
# brew puts garrett's files in place. garrett runs as root, so it must run from a folder only root can change,
# never from Homebrew's, which the user who installed it can write to: the install line in the caveats copies it
# there (the same installer as the release bundle) and starts it now and at every boot.
class Garrett < Formula
  desc "Agent of sentinels: host intrusion sentinel that stops what it catches"
  homepage "https://github.com/gary23w/sentinels"
  version "1.9.4"
  license "MIT"

  on_macos do
    url "https://github.com/gary23w/sentinels/releases/download/v1.9.4/garrett-macos.tar.gz"
    sha256 "b4c7de063ab36e377b4229d92d566f87e51c8d3ac5a738b87a001e2314fddd4a"
  end

  on_linux do
    on_intel do
      url "https://github.com/gary23w/sentinels/releases/download/v1.9.4/garrett-linux-x86_64.tar.gz"
      sha256 "ce3d4e89106eeb0d8e0d0096efe7fbd47c84d4a0d947acc9edb12c036d2d3949"
    end
    on_arm do
      url "https://github.com/gary23w/sentinels/releases/download/v1.9.4/garrett-linux-aarch64.tar.gz"
      sha256 "dcc807de7e617f3a26715e5a84917814dbb7839875a4ff7e2827ef6736dc48fd"
    end
  end

  def install
    libexec.install Dir["*"]
  end

  def caveats
    <<~EOS
      garrett runs as root, from a folder only root can change. To put it there and start it now and at
      every boot:
        sudo sh #{opt_libexec}/install.sh
      It keeps itself up to date from then on. To take it off this machine, before brew uninstall garrett:
        sudo sh #{opt_libexec}/install.sh --remove
    EOS
  end

  test do
    assert_match "garrett #{version}", shell_output("#{libexec}/garrett-agent version")
  end
end
