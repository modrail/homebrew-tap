class Rune < Formula
  desc "Deck toolkit for AI harnesses: your runes, deployed"
  homepage "https://github.com/runedeck/cli"
  version "0.8.0"
  license "EUPL-1.2"

  head do
    url "https://github.com/runedeck/cli.git", branch: "main"
    depends_on "rust" => :build
  end

  # scripts/update-formula writes this file from a published release.
  # A release carries a prebuilt rune for Apple Silicon macOS and for
  # x86-64 Linux. Every other platform builds the tagged source.
  on_macos do
    on_arm do
      url "https://github.com/runedeck/cli/releases/download/v0.8.0/rune-cli-macos-aarch64.tar.gz"
      sha256 "b8b72630506bc6cbc85d5ce380c4653b682248c10c2832d9cd9edfacfbe509e5"
    end
    on_intel do
      url "https://github.com/runedeck/cli/archive/refs/tags/v0.8.0.tar.gz"
      sha256 "f00f3e91561169b28aa53ddfea28d773edbe3da9e3085d7759ae2f21a71979ef"
      depends_on "rust" => :build
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/runedeck/cli/releases/download/v0.8.0/rune-cli-linux-x86_64.tar.gz"
      sha256 "7a24272b2be9cd313a58bbe6cdf5020e05323d3f0ca33a33823b6850e884c44b"
    end
    on_arm do
      url "https://github.com/runedeck/cli/archive/refs/tags/v0.8.0.tar.gz"
      sha256 "f00f3e91561169b28aa53ddfea28d773edbe3da9e3085d7759ae2f21a71979ef"
      depends_on "rust" => :build
    end
  end

  def install
    # The source archive and a HEAD checkout carry a manifest to build.
    # A release archive holds the binary alone.
    if File.exist?("Cargo.toml")
      system "cargo", "install", *std_cargo_args
    else
      bin.install "rune"
    end
    generate_completions_from_executable(bin/"rune", "completion", "print")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rune --version")
    system bin/"rune", "completion", "print", "zsh"
  end
end
