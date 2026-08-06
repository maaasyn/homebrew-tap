class Tuible < Formula
  desc "Keyboard-driven SQLite and DynamoDB client for terminals and agents"
  homepage "https://github.com/maaasyn/homebrew-tap"
  version "0.0.1"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on macos: :big_sur

  on_macos do
    on_arm do
      url "https://github.com/maaasyn/homebrew-tap/releases/download/tuible-v0.0.1/tuible-v0.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "6b516fea7aae2d2e603193164df938022620bd8624976c3a846f02d4ac20f8cb"
    end

    on_intel do
      url "https://github.com/maaasyn/homebrew-tap/releases/download/tuible-v0.0.1/tuible-v0.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "47fdb23d1da5a86c975878731da6649a97e91cad77dc72974fa58be08a91adbf"
    end
  end

  def install
    bin.install "tuible"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuible --version")

    database = testpath/"test.sqlite"
    database.write ""
    system bin/"tuible", "execute", database,
           "CREATE TABLE brew_test (id INTEGER)", "--yes"
    assert_match "brew_test", shell_output("#{bin}/tuible tables #{database}")
  end
end
