class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.2"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "c03b14646915514059d349cb150cad5982ddb68e92b6e3012a172cbbf42c1673"
    sha256 cellar: :any_skip_relocation, big_sur:       "8a15d3b148b0717b7dd0b1e9bbf6c47634c4018b0af37c12088e9acf4e298bcb"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "c1ca48e194a5a8ffe4bec525d1bbbfaecd781b774e9c336e12be0fcc287afbc7"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "8ccafed0081050c69b108858c58ef123785022460227c2a7555e73f442933bad"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.2/pause_0.2.2_darwin_arm64.tar.gz"
      sha256 "d2219196d0fd949f65301dd69138e45ec6c98eba5659a883a9270bd7d36b2b6f"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.2/pause_0.2.2_darwin_amd64.tar.gz"
      sha256 "b72fd1ded1527382a9cca5f65e464c261d7402e02d9e77a9fe7cdb0e0d8e0709"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.2/pause_0.2.2_linux_arm64.tar.gz"
      sha256 "ecfb7fd787b92c84272155f26dea8fe1853192f8231cacc9ca6acb118f5b4659"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.2/pause_0.2.2_linux_amd64.tar.gz"
      sha256 "2a5f24109c13539be5dbbfa9b12a440cb5e30a2e4e163d9bb74b8b5cf35eb7c1"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
