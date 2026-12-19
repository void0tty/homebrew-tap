class Manual < Formula
  desc "One search box for every command-line tool, with every flag explained"
  homepage "https://github.com/void0tty/manual"
  url "https://github.com/void0tty/manual/archive/refs/tags/v1.7.1.tar.gz"
  sha256 "2132d330d91c3b0f0ce5f299aa4314e9ab0dd2bcbee8a272b2c40ee50b4540fb"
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
