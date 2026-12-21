class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.3"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "378b4ae188414140c64b4f76958b423b82c4918f64a055dfeb037a6c0dbc4ef1"
    sha256 cellar: :any_skip_relocation, big_sur:       "99b49b6d935208fe51a1d8b51e92fc693e3ccbeab2b6f3d2c1da18c1d7d700b0"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "1c78efa4b407f6f8b486ee824f3ced427e661dc045b114899d5458b944df9802"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "9759ce4d193b2625536859e956ec274d1863c8dc18414c3a0ea9cb44e70582ee"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.3/pause_0.3.3_darwin_arm64.tar.gz"
      sha256 "b3f8550a7757e616c05e88ce75242f83be61b05c8b3d161fb4727fb19f4c93b6"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.3/pause_0.3.3_darwin_amd64.tar.gz"
      sha256 "89bc58a92bd8204865e1939aa8d025b1af0b0c65bed94169d5af78d365eaf905"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.3/pause_0.3.3_linux_arm64.tar.gz"
      sha256 "77a5002e41657248dbe4ade26dc227f6c34279666e421e355d286225954a1a79"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.3/pause_0.3.3_linux_amd64.tar.gz"
      sha256 "c1d0daa49dbedc822357150e521ef4522d73e00d2181f7368831722194c37158"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
