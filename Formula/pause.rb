class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.2"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "10c7e727830a10ead4a44e578aa7d1056993a40bbc90df17460e5c0a5a8ba82d"
    sha256 cellar: :any_skip_relocation, big_sur:       "97c7034cc58c8207d097d1a80df9b35f2f964afcea22415249669c654343367d"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "e53b8b9977fe37edc92c8eb812f4876e8042d9f6bded0d848573374d1a439a9c"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "f79b536d113d912307e84ddabad58e1530fbe6b8983810d2bf9581f255b88dd0"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.2/pause_0.3.2_darwin_arm64.tar.gz"
      sha256 "a99cd84d19a1ca4ea378d7ee49516bce31dfca8280a3f385e241681cf2cf8e78"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.2/pause_0.3.2_darwin_amd64.tar.gz"
      sha256 "f0fc7af05f6adb1ac7e7f0cd88bb5f2108a160762d566f36b80c32ba8db704ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.2/pause_0.3.2_linux_arm64.tar.gz"
      sha256 "b0fa93a8ff527f295d8ccf2c60cd36299d151cafd952edabc92a51b496b363d5"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.2/pause_0.3.2_linux_amd64.tar.gz"
      sha256 "7006b8c37565960f23026fb85d0d5a75faf3cea94d38cde4164a9c71a97787e1"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
