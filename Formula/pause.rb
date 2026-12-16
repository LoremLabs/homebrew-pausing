class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.6"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "2108561c3f302594d57bc1cb2db73ffc1878d050c34edc0c06030f12c13837a9"
    sha256 cellar: :any_skip_relocation, big_sur:       "95ef40d33782399974217e915387ca1b02051411d80be4ea463b0abc3d756b3e"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "29b9fb11ea9341ccbb1165f3a053d56c99a1115d27a1afc729671a7517ac3e2c"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "f9bd49beda2e9ccaf5a74cfc5a288f1f03344c31f1395c7612a67dbe955525e2"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.6/pause_0.2.6_darwin_arm64.tar.gz"
      sha256 "d06e813174f09a6fbcad40521d14610ffc0ebfd7896e4fd358b126f56397fc15"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.6/pause_0.2.6_darwin_amd64.tar.gz"
      sha256 "5cafa8c2f1ec546bf0b75987c6f06447602900c948d3fa5fe5fcc01f8e7ef2a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.6/pause_0.2.6_linux_arm64.tar.gz"
      sha256 "5fba3fd10f86a4f81188917a0ded4da75c8b7be61264685c7059bbb58e9638de"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.2.6/pause_0.2.6_linux_amd64.tar.gz"
      sha256 "ebecaa48eb427a11d3b8f3071da6749ea0854d8420afa55e06c2d27eaf1944c6"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
