class Pocketshell < Formula
  desc "Private peer-to-peer terminal from your phone to your server or laptop"
  homepage "https://github.com/yksanjo/pocketshell"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/yksanjo/pocketshell/releases/download/v0.1.1/pocketshell-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "57948e79fb47a7a59d121ea6a3beb92d248c648b8f80c64d6f2281a786312d80"
    end
    on_intel do
      url "https://github.com/yksanjo/pocketshell/releases/download/v0.1.1/pocketshell-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "c90b122cdbb3f4c4d1675bab6e00dc1c05a4e82a3f5f1b6ce1296bf39f64cb00"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yksanjo/pocketshell/releases/download/v0.1.1/pocketshell-v0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "18fb5c035fe74b73099537822857f3a34141cbdeaf9b677036ef69a3f155b8c7"
    end
    on_intel do
      url "https://github.com/yksanjo/pocketshell/releases/download/v0.1.1/pocketshell-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aab9da0506d31cee12a3278365ce81730eaf9d66a8b5c163c37c53f7f5a0fa85"
    end
  end

  def install
    bin.install "pocketshell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pocketshell --version")
  end
end
