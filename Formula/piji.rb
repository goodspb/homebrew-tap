# Generated with JReleaser 1.27.0 at 2027-01-02T13:12:08.990715944Z

class Piji < Formula
  desc "A coding agent for the terminal, in Java"
  homepage "https://github.com/goodspb/piji"
  version "0.4.0"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/goodspb/piji/releases/download/v0.4.0/piji-0.4.0-linux-aarch_64.zip"
    sha256 "e3a6e8373e22e811c56a5af2bf304f498695f26c17cb6215ceb7c9354dea77e3"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/goodspb/piji/releases/download/v0.4.0/piji-0.4.0-linux-x86_64.zip"
    sha256 "3bec1f7ae46b78232dd337f29d71db61aaf623a01a7a8f73b662d8681480d398"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/goodspb/piji/releases/download/v0.4.0/piji-0.4.0-osx-aarch_64.zip"
    sha256 "8cb9c56fc2bb206651571db7f905537cdc0f5deaaea746669885269a62d7fede"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/piji" => "piji"
  end

  test do
    output = shell_output("#{bin}/piji --version")
    assert_match "0.4.0", output
  end
end
