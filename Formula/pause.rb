class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.22"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "f85f888f6916ddd634adfa38a9ce4dbf0e0ee0a4cf00504c342be720baddb8db"
    sha256 cellar: :any_skip_relocation, big_sur:       "44149ff76e89168d9e9f5d0b715666c2d6f4b3aff7de35e015cc491dd6013a99"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "028e9219a76e3466fbdffdf5d94d3b47cb3f1ee82778a387b81f5e289a449a45"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "7106d9120b6b363195fdfa492ca20db2e65e8e527715c1cbc4ef61db663b0fa1"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.22/pause_0.1.22_darwin_arm64.tar.gz"
      sha256 "3c5bc2cf16d9b3e9e805f7c6cf1ddb92109b650369d5371c69123955506949c2"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.22/pause_0.1.22_darwin_amd64.tar.gz"
      sha256 "3d645758c8642b8a0ebd829402ef9aa101f0d58a3e78368b954983197be7e00c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.22/pause_0.1.22_linux_arm64.tar.gz"
      sha256 "ded8327055092cef14843c54b20476dc51c25a8bc5c80d482cf7a720ddecb4b6"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.22/pause_0.1.22_linux_amd64.tar.gz"
      sha256 "400db67158b29ca7a452d94b7e01c1ea7af5c71afabac758ba58b0e06b88a08b"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
