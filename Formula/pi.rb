require "digest"

class Pi < Formula
  desc "AI agent toolkit"
  homepage "https://pi.dev/"
  license "MIT"
  version "1.11.0"

  on_macos do
    on_arm do
      url "https://github.com/earendil-works/pi/releases/download/v#{version}/pi-darwin-arm64.tar.gz"
    end
    on_intel do
      url "https://github.com/earendil-works/pi/releases/download/v#{version}/pi-darwin-x64.tar.gz"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/earendil-works/pi/releases/download/v#{version}/pi-linux-arm64.tar.gz"
    end
    on_intel do
      url "https://github.com/earendil-works/pi/releases/download/v#{version}/pi-linux-x64.tar.gz"
    end
  end

  allow_network_access! [:build]

  def install
    # Ad-hoc verification: no pinned sha256 — check the downloaded archive
    # against upstream's SHA256SUMS for this release instead.
    sums = `curl -fsSL #{release_url("SHA256SUMS")}`
    asset = File.basename(cached_download).sub(/^.*--/, "")
    actual = Digest::SHA256.file(cached_download).hexdigest
    raise "pi #{version}: checksum mismatch for #{asset}" unless sums.include?("#{actual}  #{asset}")

    # brew may extract with the archive's root directory intact or stripped;
    # handle both by locating the tree root explicitly.
    root = buildpath
    root = root/"pi" if (root/"pi").directory?
    (libexec/"pi").install Dir[root/"*"]
    bin.install_symlink libexec/"pi/pi" => "pi"
  end

  def release_url(file)
    "https://github.com/earendil-works/pi/releases/download/v#{version}/#{file}"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi --version")
  end
end