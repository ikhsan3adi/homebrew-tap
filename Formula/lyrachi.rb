class Lyrachi < Formula
  desc "Synchronized lyrics with animated visual stages in your terminal"
  homepage "https://github.com/ikhsan3adi/lyrachi"
  license "GPL-3.0-only"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    on_arm do
      url "https://github.com/ikhsan3adi/lyrachi/releases/download/v0.5.0/lyrachi-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "2e6b80cd970d98bcb1d52cf859757af4a5dcaa2e7be7d3119101407511765e52"
    end
    on_intel do
      url "https://github.com/ikhsan3adi/lyrachi/releases/download/v0.5.0/lyrachi-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "06807d3b39b534ce72c8c0501ec0ebd3ebac2b3f61de97e115983f92bb3c11f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ikhsan3adi/lyrachi/releases/download/v0.5.0/lyrachi-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be48fa32279191f8d50e3bfc5a692b5e5d68a6e949a632eb3c290143550c94ee"
    end
    on_intel do
      url "https://github.com/ikhsan3adi/lyrachi/releases/download/v0.5.0/lyrachi-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "03339c650e4416306be3b1833bec53dd11badf9c900dd5276fb6a6a619402b0c"
    end
  end

  def install
    bin.install "lyrachi"
  end

  def caveats
    <<~EOS
      The Linux builds are linked against glibc 2.39 (the Ubuntu 24.04
      baseline). On older distributions, install the crate instead:
        cargo install lyrachi
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lyrachi --version")
  end
end
