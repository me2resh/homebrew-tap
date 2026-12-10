class Apexyard < Formula
  desc "Create and manage ApexYard ops repositories"
  homepage "https://github.com/me2resh/apexyard"
  url "https://github.com/me2resh/apexyard/releases/download/v6.0.1/apexyard-v6.0.1.tar.gz"
  sha256 "d55ecd94df15dc74860c4f993bc05b8a15be8ccda525aa736cea9add840d178c"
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
