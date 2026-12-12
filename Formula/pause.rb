class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.15"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "6781bbb2f994da83cad7eb4a37cbe850b4ad0a7bdbfead8e302d565128ba151d"
    sha256 cellar: :any_skip_relocation, big_sur:       "13d70dafee5184e74a54863ccede2f3a139565ed402e4f38fc7436a5fa48c57e"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "61b9f01c23d703c0f608eb58b1ff26ec7c8943b7179403259ba8c5ae0f0ceeab"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "f02af5be8b9919698d05e86b52d47d2240330bde255b707edde137344283574d"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.15/pause_0.1.15_darwin_arm64.tar.gz"
      sha256 "2b9fb170fb86a87a24910be18871454af7713c032e6c55fbae46dbcb8f988722"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.15/pause_0.1.15_darwin_amd64.tar.gz"
      sha256 "b47f157c4d74f659e59ef4e054149a3b9f5051964e233beb8a523cb06384389c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.15/pause_0.1.15_linux_arm64.tar.gz"
      sha256 "bce34e26bdc6ba7de156653cedaff2d06e0d0516b7c47c5c712ac9f39a6ff845"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.15/pause_0.1.15_linux_amd64.tar.gz"
      sha256 "079541a4869eb5d62d518462ac4a096ef557bb00630e7690b090cbd6d3ca73e2"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
