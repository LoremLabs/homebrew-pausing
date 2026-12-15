class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.3"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "83d34fd7df3d1ff7e654b95230b8283d7f25536c84b5dddaa4d03772be006091"
    sha256 cellar: :any_skip_relocation, big_sur:       "2d0978d4c4336ba6573c21e3df9d812bf641a97a2dbfb4615e80fa93635a0783"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "cfdd73139ca32d5e5012efae385e566b4e2eec0dff40354e3799011c6354634b"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "b84911badb4f5714ab12ffb3d2cdd427b1a79df543e0117cf59bc531f83e07ce"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.3/pause_0.2.3_darwin_arm64.tar.gz"
      sha256 "33f96a14f2ff9e57f3e68b521d1f1b07721f3d1a5ca2fb874d2406379de2d443"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.3/pause_0.2.3_darwin_amd64.tar.gz"
      sha256 "b74031b5811b5f3aae56dac6d8f59148fa24ebf451b6338b8a4cad5634595b90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.3/pause_0.2.3_linux_arm64.tar.gz"
      sha256 "be761b4059e6d9d81e6dd4ff329c8df415b885b6543cb0b3c6a05982d55490c5"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.3/pause_0.2.3_linux_amd64.tar.gz"
      sha256 "ac46155db864755b92e3d8f7fef849b9edbe7eea3b678c4c3bcf9f100bbfb42b"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
