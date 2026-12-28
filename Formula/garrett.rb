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
  version "1.9.8"
  license "MIT"

  on_macos do
    url "https://github.com/gary23w/sentinels/releases/download/v1.9.8/garrett-macos.tar.gz"
    sha256 "91f82b40651dc623db45cf47e41b9f07bb171124e1d8d356f668d66e21d2fe7b"
  end

  on_linux do
    on_intel do
      url "https://github.com/gary23w/sentinels/releases/download/v1.9.8/garrett-linux-x86_64.tar.gz"
      sha256 "a2ee465bc4c249003899613572ba2d0e00e78282a6143257e3c1fa06ccb0878f"
    end
    on_arm do
      url "https://github.com/gary23w/sentinels/releases/download/v1.9.8/garrett-linux-aarch64.tar.gz"
      sha256 "ce202c9bfa7dc77454b330aef6d416a7239b767f3b07e2efef845df273e8c7c6"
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
