class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.5"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "fb3c94e013be76f04cbfe99017034923feebc7390dfc20bf047b5ac2a788bc14"
    sha256 cellar: :any_skip_relocation, big_sur:       "e7d0994ae91194d338baa1229ccca7fec02709ff8c17d959c5bb73e9b1e011a6"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "f4ccd7b337cc8fb30cda16f30621ea171a8b549f2b3335ca759b0a8d4a747ba1"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "29f639ddbf394ca3c1e4fb3661e05f52e5e9f677afad1b9dd297a845f5314222"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.5/pause_0.3.5_darwin_arm64.tar.gz"
      sha256 "5121313e2ce97613510ea33fe58a3dea39693b199c4b42e61abbf721fb66e77c"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.5/pause_0.3.5_darwin_amd64.tar.gz"
      sha256 "7595b197cf215759f6c3b6b7828592fc3d6203298d73130a90bcc7508bdccb1f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.5/pause_0.3.5_linux_arm64.tar.gz"
      sha256 "29d14d82887fd2e58781034891abaac9bed2f1d39d7fa8c77dc5d9781844ce0f"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.5/pause_0.3.5_linux_amd64.tar.gz"
      sha256 "dcc5c70e301f0cc54cd9a50c831c547b6d0da50de0c37d69253f49c1f79247b0"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
