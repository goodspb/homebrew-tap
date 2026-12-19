# Generated with JReleaser 1.27.0 at 2026-12-19T15:27:13.735448215Z

class Piji < Formula
  desc "A coding agent for the terminal, in Java"
  homepage "https://github.com/goodspb/piji"
  version "0.1.0"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/goodspb/piji/releases/download/v0.1.0/piji-0.1.0-linux-aarch_64.zip"
    sha256 "cf2f811e94327e1a05352ff52283cd86ef302670675514f2707c8275b7f55cd2"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/goodspb/piji/releases/download/v0.1.0/piji-0.1.0-linux-x86_64.zip"
    sha256 "8bdff4215f920b73e4ba17df06e4f1f042c486a718d4cb1df3aa70ec57e51c91"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/goodspb/piji/releases/download/v0.1.0/piji-0.1.0-osx-aarch_64.zip"
    sha256 "44ed0cc0ca0d8dd79134c4386168c4bc279ab5e6ad5ac2a445da84de474d76b7"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/piji" => "piji"
  end

  test do
    output = shell_output("#{bin}/piji --version")
    assert_match "0.1.0", output
  end
end
