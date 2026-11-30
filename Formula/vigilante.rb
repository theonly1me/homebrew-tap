class Vigilante < Formula
  desc "Show the new powers that a pull request gives to code, CI, and AI agents"
  homepage "https://github.com/theonly1me/vigilante"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/theonly1me/vigilante/releases/download/v0.3.3/vigilante-aarch64-apple-darwin.tar.gz"
      sha256 "37f7d398daed8ed075f68145952476908c9b24de6a9c71144e8bd884ec9932c5"
    end
    on_intel do
      url "https://github.com/theonly1me/vigilante/releases/download/v0.3.3/vigilante-x86_64-apple-darwin.tar.gz"
      sha256 "902faf3c900fc87990ec4ac5b2547afcbb3cc4d97d7c337d2cdeee343e5b3c98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theonly1me/vigilante/releases/download/v0.3.3/vigilante-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f6362e4cda39741c1773a6698299b08d6dd91ec428fa8678b772d71f05392c0a"
    end
    on_intel do
      url "https://github.com/theonly1me/vigilante/releases/download/v0.3.3/vigilante-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ddbbc1c5b83344cbb12159325d729f5ef20e8fbe478fc4be5ee0e5d35af512e2"
    end
  end

  def install
    bin.install "vigilante"
  end

  test do
    assert_match "vigilante #{version}", shell_output("#{bin}/vigilante --version")
  end
end
