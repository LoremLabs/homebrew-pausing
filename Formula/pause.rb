class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "f9ccaade0c72c706b655a5861da8140d0104f706ce080479046dc94f12b2a6bf"
    sha256 cellar: :any_skip_relocation, big_sur:       "834e161bf87519439b64e077a35c1936d03cc3729761a66d7d4755b2b386e50c"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "e7f1760300ffd54db5fd28ed3b7c52aec602fb00dc45b7f96eafdfe80727f981"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "16b7ff96bfe331a52ab475128003fe1bf2202750376dff33441d08ef2e7a5dd8"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.0/pause_0.2.0_darwin_arm64.tar.gz"
      sha256 "3050cd455f1887148468d8d6e9a70e31bb61700815432a685c0df2020badec14"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.0/pause_0.2.0_darwin_amd64.tar.gz"
      sha256 "48d140d4d491941d617de81df1bbdaf07ad32e3818040e913798ad720161d577"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.0/pause_0.2.0_linux_arm64.tar.gz"
      sha256 "7a724b80c6aac73c4d73364d89ef8b07947b3783d3b98419109e4dec19f9a3d4"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.0/pause_0.2.0_linux_amd64.tar.gz"
      sha256 "0d1460ab8ae2fe49d22579537b2a9ea2e53f155876b5d51266dae9df5b523a76"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
