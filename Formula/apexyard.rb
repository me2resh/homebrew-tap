class Apexyard < Formula
  desc "Create and manage ApexYard ops repositories"
  homepage "https://github.com/me2resh/apexyard"
  url "https://github.com/me2resh/apexyard/releases/download/v6.0.0/apexyard-v6.0.0.tar.gz"
  sha256 "6fac13fb33112ff98123d14f2d4bd480f94182e15b05e892c057afe93235d9b0"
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
