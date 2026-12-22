class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.7"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "0fc83b881ff41af7fa968131f3fba370b6b10988490428478030b621832c30f9"
    sha256 cellar: :any_skip_relocation, big_sur:       "5916d174c43844d5dd03607e1bec4e2d57e4ffb3e528ca8013769ff9f3451848"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "df447c60a8a8679f8569f9aaafd06fba7b9fda3d06a33f79ff9071290b31794d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "fb32b5af588d1136f3c9a8f4b5c3a5d2c95509727097f39ef1bd68a48f042bc1"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.7/pause_0.3.7_darwin_arm64.tar.gz"
      sha256 "f3dac7fff8cf05f04eee656b81dc056cf04049576e7fc2b217bb22dafaa56c99"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.7/pause_0.3.7_darwin_amd64.tar.gz"
      sha256 "b6ec823b38bbb12db987feba238b00cf049ea066cffa256d17730a5d544a5be5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.7/pause_0.3.7_linux_arm64.tar.gz"
      sha256 "f92f3527bcd98f3472915d9c8bca194cf722a0e205fef55a5669044062e13ed3"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.7/pause_0.3.7_linux_amd64.tar.gz"
      sha256 "38fed9bca7b9f6c29c3250aca94725ac11df95f76a452d0c9cd8042519559e4a"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
