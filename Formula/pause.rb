class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.20"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "373c04252c23b94a9df0c9b3cadcc88d02cb3cfd67ab03ee6897530b8879e40f"
    sha256 cellar: :any_skip_relocation, big_sur:       "b41b82a4147cf7f7986b26baf3aeb42dc980a06e36d2e859d51240ffd46c8c59"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "1969f7813e634079bc286c81cedf9e331d93bf367d515d4337f69d092c970b3b"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "703af4798429e1ba8a19fbc44f8aa165f667ef12fd1df091de2912191d384699"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.20/pause_0.1.20_darwin_arm64.tar.gz"
      sha256 "13b8aa6ff88791b3b57c323505ffd08cc0cc5b8a348ad39b253c4e1683175619"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.20/pause_0.1.20_darwin_amd64.tar.gz"
      sha256 "0259dafef63d4a53d6e900d077c2a29fa391a8a02d0c4037b88a3194236cc7e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.20/pause_0.1.20_linux_arm64.tar.gz"
      sha256 "e49195e74fbd52efa9dea7e5b3240eb423363607c4e080e2e4b87ba6f5fa3c37"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.20/pause_0.1.20_linux_amd64.tar.gz"
      sha256 "22ad777f3686d8ab09b208ce288e8dd2cbfae157606c49b58924842a89c5de22"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
