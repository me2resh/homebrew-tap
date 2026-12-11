class Apexyard < Formula
  desc "Create and manage ApexYard ops repositories"
  homepage "https://github.com/me2resh/apexyard"
  url "https://github.com/me2resh/apexyard/releases/download/v6.1.0/apexyard-v6.1.0.tar.gz"
  sha256 "169973dc6ee49804dd4aaa6271febbf71c312593f1f954422d1d642d6143a78f"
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
