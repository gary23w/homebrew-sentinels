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
  version "1.9.6"
  license "MIT"

  on_macos do
    url "https://github.com/gary23w/sentinels/releases/download/v1.9.6/garrett-macos.tar.gz"
    sha256 "0b15a0c14fd342ade87c4c8545b8717f333a48c67310c5acfd4cedaa2a65879a"
  end

  on_linux do
    on_intel do
      url "https://github.com/gary23w/sentinels/releases/download/v1.9.6/garrett-linux-x86_64.tar.gz"
      sha256 "99494cdc2891faac38c98729cf9aeb4deb0530819d0aff2e37f06a44f619c9e8"
    end
    on_arm do
      url "https://github.com/gary23w/sentinels/releases/download/v1.9.6/garrett-linux-aarch64.tar.gz"
      sha256 "b2eac2d98e55fc0210f89bf008e39c5f842baab39ec130a050375cd1c0dba282"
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
