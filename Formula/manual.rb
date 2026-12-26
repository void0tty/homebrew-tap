class Manual < Formula
  desc "One search box for every command-line tool, with every flag explained"
  homepage "https://github.com/void0tty/manual"
  url "https://github.com/void0tty/manual/archive/refs/tags/v1.9.0.tar.gz"
  sha256 "0ba9546bc097194181d8f8ab26c04b8b8e80253cff49c16a9deebd92e035378b"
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
