class Webtree < Formula
  desc "Read and drive a browser tab as a folder of plain files"
  homepage "https://github.com/zdk/webtree"
  url "https://github.com/zdk/webtree/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "a04e76ea10ca51c653122e3f9bd689e4b4850ee1c434df5bd977fed875e4b72d"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    on_macos do
      <<~EOS
        The first run opens System Settings > Privacy & Security > Accessibility.
        Turn on your terminal app there.
      EOS
    end
  end

  test do
    assert_match "webtree open", shell_output("#{bin}/webtree help")
  end
end
