class Apexyard < Formula
  desc "Create and manage ApexYard ops repositories"
  homepage "https://github.com/me2resh/apexyard"
  url "https://github.com/me2resh/apexyard/releases/download/v6.2.0/apexyard-v6.2.0.tar.gz"
  sha256 "c19bbba61312767e4b95d73d63dc18ea536c523e2c17fac244fbb09d93924a9f"
  license "MIT"

  depends_on "gh"
  depends_on "jq"

  def install
    libexec.install "bin", ".claude"
    (bin/"apexyard").write_env_script libexec/"bin/apexyard", APEXYARD_INSTALL_CHANNEL: "brew"
  end

  test do
    assert_match "Usage: apexyard", shell_output("#{bin}/apexyard --help")
  end
end
