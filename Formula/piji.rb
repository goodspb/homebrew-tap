# Generated with JReleaser 1.27.0 at 2026-12-22T15:01:06.889090747Z

class Piji < Formula
  desc "A coding agent for the terminal, in Java"
  homepage "https://github.com/goodspb/piji"
  version "0.2.0"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/goodspb/piji/releases/download/v0.2.0/piji-0.2.0-linux-aarch_64.zip"
    sha256 "27410213dc6d91352b633fc21626a55b3132e3af53fb6b7a04c1d991699fe46b"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/goodspb/piji/releases/download/v0.2.0/piji-0.2.0-linux-x86_64.zip"
    sha256 "7e311e69e2aa7efa09bc24c74be38bcae60eeafccfbd5ef3edd76fb860c9faa1"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/goodspb/piji/releases/download/v0.2.0/piji-0.2.0-osx-aarch_64.zip"
    sha256 "4cf847a7450a81977710731426d183add3575947a1836e8badce607611aab2d1"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/piji" => "piji"
  end

  test do
    output = shell_output("#{bin}/piji --version")
    assert_match "0.2.0", output
  end
end
