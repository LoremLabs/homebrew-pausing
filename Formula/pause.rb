class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.5"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "a366e17c30e5d07b6b004596e9efd1912da7cfe5f4ed107c75fa9726bf68b9b7"
    sha256 cellar: :any_skip_relocation, big_sur:       "bcb07595ccecaa19968d3b125764989de7674bad86191436677018cdf32c89cb"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "b00bacc3bd65d346fbd169ee520e7f643f13cb09912ba86083a5ec285f683c8b"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "44b188c45cfe681a4641c04b2fc31e1b704a3b9dff51f29712b9228f5241c530"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.5/pause_0.2.5_darwin_arm64.tar.gz"
      sha256 "85dbf4abfe110d4e3ee93508a1737b2e625629790940d1dbcf29459170977ca4"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.5/pause_0.2.5_darwin_amd64.tar.gz"
      sha256 "8ec4cd10c81a220743e177b70f6e95cd1cd43871430f07b325004966f4e26811"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.5/pause_0.2.5_linux_arm64.tar.gz"
      sha256 "fd5adf0c599745a2860a05e1276695cabe8956ab2b619540caa725da320abb14"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.5/pause_0.2.5_linux_amd64.tar.gz"
      sha256 "124c410aa39fb0e1f200c1d9929cb85749793f9c4b9475a266b253f293238bbf"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
