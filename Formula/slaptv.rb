class Slaptv < Formula
  desc "Personal stream TV & media player with Web Remote, Cast, and RTSP support"
  homepage "https://slaptv.com"
  version "0.0.2"

  depends_on "mpv"

  on_macos do
    on_arm do
      url "https://github.com/esiddiqui/homebrew-tap/releases/download/v0.0.2/slaptv_0.0.2_darwin_arm64.tar.gz"
      sha256 "30c76a272854a1564e36fe92c6c8f815d6e8c073f7d5cdc9d5c5323344cd78ec"
    end

    on_intel do
      url "https://github.com/esiddiqui/homebrew-tap/releases/download/v0.0.2/slaptv_0.0.2_darwin_amd64.tar.gz"
      sha256 "e58d8e9d21454853a7dbd74daf9f0fde01fa4f77f3efb833579cfd2024b4e919"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/esiddiqui/homebrew-tap/releases/download/v0.0.2/slaptv_0.0.2_linux_arm64.tar.gz"
      sha256 "5b3bbc1c1656b94d756b679fac37c327c15c99f861aeb9d3e2b66a30a67f57e0"
    end

    on_intel do
      url "https://github.com/esiddiqui/homebrew-tap/releases/download/v0.0.2/slaptv_0.0.2_linux_amd64.tar.gz"
      sha256 "267f0f51d682788647f02bdf4bec2b7e367205dcd6ff52cebfa2e47b825a9d1d"
    end
  end

  def install
    bin.install "slaptv"
    pkgshare.install "config.example.yaml" if File.exist?("config.example.yaml")
  end

  def caveats
    <<~EOS
      Run 'slaptv doctor' to verify mpv, ffmpeg, and local database readiness.
      Optional: install 'ffmpeg' (brew install ffmpeg) for Chromecast subtitle extraction and in-browser RTSP streaming.
    EOS
  end

  test do
    assert_match "slaptv", shell_output("#{bin}/slaptv --version")
  end
end
