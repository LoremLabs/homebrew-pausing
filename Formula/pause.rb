class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.16"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e7078eeecee1ec195e8638cc35835ef7f1c31b617009f614c18e6a9c06ba4e76"
    sha256 cellar: :any_skip_relocation, big_sur:       "954584387ae81a843af86f38e0267e1edda8ddc501947a24bc0884a89aa988df"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "d01458fe6a68678c1a4dcf3b0040cc95192a915c8582f79384220db26c29a422"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "a0bc5253d11a342ac40dc9e67ee9a6431e21e40f54627bb0b3c0139e4271dedd"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.16/pause_0.1.16_darwin_arm64.tar.gz"
      sha256 "7d2c210e1521fe7844555cd5bcdfa18e32faf01d6b408a337588ced0c7ff8426"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.16/pause_0.1.16_darwin_amd64.tar.gz"
      sha256 "3319446eb24d5b675b55725c39813ec612bd88c48ffc7fb082654034011d9018"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.16/pause_0.1.16_linux_arm64.tar.gz"
      sha256 "df463d0283acb325cf052f9d7208f39c13554ef8c22c1c343dc6d9673f5ab415"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.16/pause_0.1.16_linux_amd64.tar.gz"
      sha256 "5396421dde9d702658ff5a6933a3fb6e858a3067c235177fd72f79d360cbf0f8"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
