class Dayline < Formula
  desc "Goals and a daily todo list for your terminal"
  homepage "https://github.com/AryanAg08/dayline"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/AryanAg08/dayline/releases/download/v0.1.0/dayline_0.1.0_darwin_arm64.tar.gz"
      sha256 "b17a79db0b4f83725c832fb86b557f3c61490ac564a5c6f9428aab087d59caf4"
    end
    on_intel do
      url "https://github.com/AryanAg08/dayline/releases/download/v0.1.0/dayline_0.1.0_darwin_amd64.tar.gz"
      sha256 "e434555c6f7deb94869ee150b31a6e23315a7c6802bc863a5d7a6db616885ad6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AryanAg08/dayline/releases/download/v0.1.0/dayline_0.1.0_linux_arm64.tar.gz"
      sha256 "fea0519ac331b4f616c7477bce19f6814ab03a9eac29c06030e2bb0613606762"
    end
    on_intel do
      url "https://github.com/AryanAg08/dayline/releases/download/v0.1.0/dayline_0.1.0_linux_amd64.tar.gz"
      sha256 "789bfbf1a128b6f5e6e72bd78c6b0802baf9ebf1c49d11c0f265ac42d25487b8"
    end
  end

  def install
    bin.install "dayline"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dayline --version")
  end
end
