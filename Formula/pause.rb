class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.16"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "2764f2467e71a2c2b4f42307f6e3352bdcf1c1211a2d91ffbf53efa0c7ea5084"
    sha256 cellar: :any_skip_relocation, big_sur:       "c0d1e632b45659a687d085f3777be4807a30af5389a7124bb32419b7a4678195"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "901e995d9bf8e25845b04f47b66a0b74f96bfdf70d6818419a51c6dd313914cf"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "89a339c50afe2ca4102b565b6428ac4571c8b2f520ba052a5b55fd7d81d07807"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.16/pause_0.3.16_darwin_arm64.tar.gz"
      sha256 "f8c8dc07eb3f658114246fd03a99cdf8244bcd814949b755b82b8ae6e4e047b2"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.16/pause_0.3.16_darwin_amd64.tar.gz"
      sha256 "8dbcdd995a439c7412a4272f94dc65a13fa8eea04d517f25e46f3474f1cf6ca3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.16/pause_0.3.16_linux_arm64.tar.gz"
      sha256 "d726b3333d1e67dd58524595ee863db740edf7ee382f24b343b225ee74f90d29"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.16/pause_0.3.16_linux_amd64.tar.gz"
      sha256 "3a4cf0955d8f0a14b27fbbb21c852028b96de8f993a2fe2bd39fef4b4c546984"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
