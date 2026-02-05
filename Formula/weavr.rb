class Weavr < Formula
  desc "Self-hosted workflow automation with AI agents"
  homepage "https://openweavr.ai"
  url "https://registry.npmjs.org/@openweavr/weavr/-/weavr-0.1.2.tgz"
  sha256 "045e09d9916b3c1edfadfba10fe067ec72c8efe859d855c7d14cd89b3d2dd983"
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
