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
  version "1.9.7"
  license "MIT"

  on_macos do
    url "https://github.com/gary23w/sentinels/releases/download/v1.9.7/garrett-macos.tar.gz"
    sha256 "b5818ba5857fc10c206fc95367d0cdabeccd60abe20f311f423c14e4367debb6"
  end

  on_linux do
    on_intel do
      url "https://github.com/gary23w/sentinels/releases/download/v1.9.7/garrett-linux-x86_64.tar.gz"
      sha256 "54adc715f8948e03eee6f128e40377046f4c6209474bcb820a22bd0850e7fdfc"
    end
    on_arm do
      url "https://github.com/gary23w/sentinels/releases/download/v1.9.7/garrett-linux-aarch64.tar.gz"
      sha256 "7b3990ac7f530fcd8d72e291753cced7bb5f4e094cf3426d041702a99aef4488"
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
