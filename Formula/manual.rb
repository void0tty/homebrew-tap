class Manual < Formula
  desc "One search box for every command-line tool: plain-word questions, real examples, every flag explained"
  homepage "https://github.com/void0tty/manual"
  url "https://github.com/void0tty/manual/archive/refs/tags/v1.5.0.tar.gz"
  sha256 "3ba22275e73b6151ef949a42236b84ca623a43990a87f4307552db7640e7498c"
  license "MIT"

  depends_on "fzf"

  def install
    bin.install "manual"
    generate_completions_from_executable(bin/"manual", "completion")
  end

  def caveats
    <<~EOS
      The first run downloads the offline data once (~25 MB).
      Refresh it any time with:  manual update
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/manual --version")
    assert_match "compdef", shell_output("#{bin}/manual completion zsh")
  end
end
