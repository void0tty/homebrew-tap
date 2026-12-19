class Manual < Formula
  desc "One search box for every command-line tool, with every flag explained"
  homepage "https://github.com/void0tty/manual"
  url "https://github.com/void0tty/manual/archive/refs/tags/v1.6.0.tar.gz"
  sha256 "656e44ae6917064c339983db983b9e28211489c1346d07c7caa24b0ddd283f3d"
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
