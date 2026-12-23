class RepoCompanion < Formula
  desc "Git-backed documentation and guidance for coding agents"
  homepage "https://repocompanion.com"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/repocompanion/companion/releases/download/v0.3.0/companion_0.3.0_darwin_arm64.tar.gz"
      sha256 "11042b011d8122f02ff5627ccc7968d9486c80f8cd02a74c152d6c248ea76e6e"
    else
      url "https://github.com/repocompanion/companion/releases/download/v0.3.0/companion_0.3.0_darwin_amd64.tar.gz"
      sha256 "86e1f0240cb84ea5712f779f547e6802ccbc9627557083635acb69d2af24cba6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/repocompanion/companion/releases/download/v0.3.0/companion_0.3.0_linux_arm64.tar.gz"
      sha256 "3c1ca2c2d46358d7137b9d31391eefb204dbb319aa565c992dcfd56968e203f1"
    else
      url "https://github.com/repocompanion/companion/releases/download/v0.3.0/companion_0.3.0_linux_amd64.tar.gz"
      sha256 "e15caa135ee502d989a79f2994b0ff89467db4e7c4850bff7b00b42c88818030"
    end
  end

  def install
    bin.install "companion"
    generate_completions_from_executable(bin/"companion", "completion")
  end

  def caveats
    <<~EOS
      Optional: Universal Ctags adds non-Go symbol indexing.
        brew install universal-ctags

      GitHub PR operations need a token from COMPANION_FORGE_TOKEN,
      forge.token, or `gh auth token`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/companion version")
  end
end
