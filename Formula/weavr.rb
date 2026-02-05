class Weavr < Formula
  desc "Self-hosted workflow automation with AI agents"
  homepage "https://openweavr.ai"
  url "https://registry.npmjs.org/@openweavr/weavr/-/weavr-0.1.0.tgz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  license "MIT"

  depends_on "node@22"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    system bin/"weavr", "--version"
  end
end
