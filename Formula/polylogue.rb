class Polylogue < Formula
  desc "Local, single-writer archive for AI coding/chat sessions (Claude, ChatGPT, Codex, Gemini)"
  homepage "https://github.com/Sinity/polylogue"
  url "https://files.pythonhosted.org/packages/97/4c/ead44372f56fe15a03be5dca6923a902dc5b53f571113399fedc03140133/polylogue-0.2.0.tar.gz"
  sha256 "e16cd4c90b8e69b60b4279853141aab0b546913c271a393e5d2b2e829d502162"
  license "MIT"

  depends_on "python@3.13"

  def install
    venv_dir = libexec
    system Formula["python@3.13"].opt_bin/"python3.13", "-m", "venv", venv_dir
    system venv_dir/"bin/pip", "install", "--upgrade", "pip"
    system venv_dir/"bin/pip", "install", "polylogue==#{version}"
    bin.install_symlink venv_dir/"bin/polylogue"
    bin.install_symlink venv_dir/"bin/polylogued"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/polylogue --version")
  end
end
