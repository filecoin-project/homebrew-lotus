# This file was generated - DO NOT EDIT
class Lotus < Formula
  desc "A homebrew cask for installing the Lotus node from filecoin-project/lotus"
  homepage "https://filecoin.io"
  version "1.39.2"
  license "MIT"

  depends_on "hwloc"

  on_macos do
    on_arm do
      url "https://github.com/filecoin-project/lotus/releases/download/v1.39.2/lotus_v1.39.2_darwin_arm64.tar.gz"
      sha256 "4f6dcd3d53cba01b7838a35520bd90dbac2bb800bf17a53ae2b2a625e80c86d5"

      def install
        bin.install "lotus"
      end
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/filecoin-project/lotus/releases/download/v1.39.2/lotus_v1.39.2_linux_amd64_v1.tar.gz"
        sha256 "0f1dc4d786ca161d3aa1a4960a2f7721b8e68921964ca0f0461b5401ddde2236"

        def install
          bin.install "lotus"
        end
      end
    end
  end

  test do
    system "#{bin}/lotus --version"
  end
end
