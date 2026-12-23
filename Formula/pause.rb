class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.10"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "6b9e7b04512f6c2cc04d4637290edaab7e39394dd142c2b5916e1f6cf6175d0d"
    sha256 cellar: :any_skip_relocation, big_sur:       "cdeacc1be6f6e087775da15067ecf5eb99b2f07ab82dca6fbf138fd659daf597"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "c1290c6882f6e0acb99cfe6f9dedd5e93791c06d4b02c6ec25221048acdacfee"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "de6f02530fdbfbb3555b2ec86bd6b98dff98bab82abc047b39b00f979539814a"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.10/pause_0.3.10_darwin_arm64.tar.gz"
      sha256 "bb0c836befb36e75eb99b1cbeb28247f7454add5d14d4468a70c910abc6edc24"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.10/pause_0.3.10_darwin_amd64.tar.gz"
      sha256 "0e9e0347a25214268af7818a422a93e5d3492a22f59e3aa7038dfdf35da87926"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.10/pause_0.3.10_linux_arm64.tar.gz"
      sha256 "7cc595dc1e6c1ec847d701e400e174358e4ecec160fa989ac85826fd054bb125"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.10/pause_0.3.10_linux_amd64.tar.gz"
      sha256 "206da8dfdb0364ad147dfe9b207587133be7853f1c7dac1a30070dce3642c5f0"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
