class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "d8553acc79e77d70477036bbb1f6463012981baa8283f477314e3862cd9d235e"
    sha256 cellar: :any_skip_relocation, big_sur:       "3ff787f9411bb858f6c4f6f366c63426e6cdef9cd15bbe6e4589768f50f03a2e"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "d40f03230228a8691dd0e7e6917c1e3254cc518e92dea71900ab73963fd20c04"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "7f77bfa286430d98fbdb614960dc91efd3fafc3c63e5e070f24dd38c94ae0e79"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.1/pause_0.3.1_darwin_arm64.tar.gz"
      sha256 "fe39c240f46b0e58d175c9694c23cacb038590f6d0716faf52cf5d47d99750b8"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.1/pause_0.3.1_darwin_amd64.tar.gz"
      sha256 "438222de1a19ebef21ece6827f038948b71759a5b6099cecf056b3263cba6edb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.1/pause_0.3.1_linux_arm64.tar.gz"
      sha256 "c399d74a9393dc0e438455dff67f7e333749c0f5ddca27615e595f701811de9b"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.3.1/pause_0.3.1_linux_amd64.tar.gz"
      sha256 "85a234524192f620f456518a882aee9411ad15a8f1de00d84720b38a18a1d18c"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
