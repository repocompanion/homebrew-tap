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
      url "https://github.com/repocompanion/companion/releases/download/v0.3.1/companion_0.3.1_darwin_arm64.tar.gz"
      sha256 "68078757f56ef9158f9440eecfe9f8dd025ef78b82f927eed67bd42931cec083"
    else
      url "https://github.com/repocompanion/companion/releases/download/v0.3.1/companion_0.3.1_darwin_amd64.tar.gz"
      sha256 "bd96019c09338023e52d6dd3abf5f3054f50a2b71470ec2977af0180686372f0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/repocompanion/companion/releases/download/v0.3.1/companion_0.3.1_linux_arm64.tar.gz"
      sha256 "3203535a979c11921a5161ef84631b941812f4ce824c6bdad2dc2bfa2cd9c632"
    else
      url "https://github.com/repocompanion/companion/releases/download/v0.3.1/companion_0.3.1_linux_amd64.tar.gz"
      sha256 "863cf9e43ad6b3f0db901b97c8d75cb46530116028808697363f60d6adb62dd2"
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
