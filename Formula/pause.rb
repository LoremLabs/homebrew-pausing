class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.13"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "fa743d9aa4aadebd184efeb21bc7ebb645689fed7f8316450e8f45be4455bd32"
    sha256 cellar: :any_skip_relocation, big_sur:       "4278b1db1301096e10c523e15ee811d6c18b491d6c4c509be8dfed28fe289fa4"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "99f9e78bf7f59b6f28257d0a9806fe6f50272b62cf72949cfec918e559034265"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "420bf113298d0cd9d66d838fb34a5dd63c528880690b7661b821e0da67f5f335"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.13/pause_0.3.13_darwin_arm64.tar.gz"
      sha256 "8b2e4eb342775b7e7670218941b50d31dccba3df9b52673cb2ed82bf8b612db3"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.13/pause_0.3.13_darwin_amd64.tar.gz"
      sha256 "5730c6d23b3c35b5cc8d68c73e0fa598fe0ef37794ac6251e156ef8a902c2af6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.13/pause_0.3.13_linux_arm64.tar.gz"
      sha256 "d7071b9c27b6fecca62e2497e7d7d7bf680ce3c085417f3aa1c8a907c4e9afdb"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.13/pause_0.3.13_linux_amd64.tar.gz"
      sha256 "846b76175581d3d6ec15c9e3d27018f56897d9d81a9655e3eb318d397685a389"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
