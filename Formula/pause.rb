class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.11"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "89262624cd26e93f0ddec6c8a23eb4200af014ce13e45c78f971e7f97abffd0e"
    sha256 cellar: :any_skip_relocation, big_sur:       "746b7dc58d5aa497a8c546da130e1d9bfb0e1776b2c4f4e10420d9361d0553dd"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "98e44a650cff6a81b33c8a593f5ba9b1249957002a8a96c7ace7b68c74a59710"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "c993cec2be3dcb85c06decb8ae71c1cac85d2ef6b35745432eff88dfcfb8f3de"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.11/pause_0.3.11_darwin_arm64.tar.gz"
      sha256 "48e8a4ef0a2a0ee62bfd9dab494b62e683ea55a695e5c91b53d44eccc40af5c1"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.11/pause_0.3.11_darwin_amd64.tar.gz"
      sha256 "4466a397834e8733ed98ebbaa7a79a53b8a5ae7206f319a0281aa31b79278e2f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.11/pause_0.3.11_linux_arm64.tar.gz"
      sha256 "4bf1c16b15e4552807c6ad5913e70f1cb79ba80b61480f466a959df2f5084798"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.11/pause_0.3.11_linux_amd64.tar.gz"
      sha256 "73cb8e11eca2d04765a98ddcc52ff85ee720f2bce3db05143320d7f843e7c01f"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
