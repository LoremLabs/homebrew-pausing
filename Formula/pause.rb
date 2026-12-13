class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.21"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "acba5c08db95ca4a08f5a4b433e8523814c83e032204736c78be8e3104e4c4c9"
    sha256 cellar: :any_skip_relocation, big_sur:       "49937c151e9baccbe56677ad1214b970c5a56f2e621cbdb1a8c19ded7d329246"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "65538bd5d28c25a078474473c7d10fbd09fd9b6602e5c231e52f6efe33e9bd41"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "2b5968b030d1e661f81fb7af9b5adefbc3c9a9394fc6d227b4217babb01bd41c"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.21/pause_0.1.21_darwin_arm64.tar.gz"
      sha256 "6894beb20e9128c6cf57e4b2c7979d20968be769e19efd048a03970814522c2c"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.21/pause_0.1.21_darwin_amd64.tar.gz"
      sha256 "ac83d02c79272e06b728e88bd78c641199415e6f8f581fac83594d6ef0bc832b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.21/pause_0.1.21_linux_arm64.tar.gz"
      sha256 "d6b72fff1dfdb233d40d7e84fa5e462e337adbc829b6ec19a063d16ff14c1721"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.21/pause_0.1.21_linux_amd64.tar.gz"
      sha256 "1f92dd2dc368ae66940d665533c792b501a7768b5ea210dff9202724fd5565f1"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
