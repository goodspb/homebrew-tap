# Generated with JReleaser 1.27.0 at 2026-12-28T12:26:45.898891511Z

class Piji < Formula
  desc "A coding agent for the terminal, in Java"
  homepage "https://github.com/goodspb/piji"
  version "0.3.0"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/goodspb/piji/releases/download/v0.3.0/piji-0.3.0-linux-aarch_64.zip"
    sha256 "0c3aa52e7358b66e624a008693002adc52e42557e20fe451e09cb05ab022cfdf"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/goodspb/piji/releases/download/v0.3.0/piji-0.3.0-linux-x86_64.zip"
    sha256 "ad85f36b52836d0fc0a418bbc0a3cf4e9136766e8d18f50c14d6a45e77916245"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/goodspb/piji/releases/download/v0.3.0/piji-0.3.0-osx-aarch_64.zip"
    sha256 "36bd310f0add84a24c54a1f66161694ddabd321f12491d0ea4874f47fd3022a4"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/piji" => "piji"
  end

  test do
    output = shell_output("#{bin}/piji --version")
    assert_match "0.3.0", output
  end
end
