class Tuible < Formula
  desc "Keyboard-driven SQLite and DynamoDB client for terminals and agents"
  homepage "https://crates.io/crates/tuible"
  url "https://static.crates.io/crates/tuible/tuible-0.0.2-alpha.1.crate"
  sha256 "b1b260ec2ca019612f8481397ba9be56a2ce10d1529bdd6d4d8a7c8d1d0e133d"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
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
