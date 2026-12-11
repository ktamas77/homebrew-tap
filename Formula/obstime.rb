class Obstime < Formula
  desc "Pause Siri / Apple Intelligence while OBS Studio runs on macOS"
  homepage "https://github.com/ktamas77/obstime"
  url "https://github.com/ktamas77/obstime/releases/download/v0.1.1/obstime-v0.1.1-macos-universal.tar.gz"
  sha256 "a0bb9dcec6a95d674f0162d05ce204bee6aba9ec182f08e1ba014d297749b91a"
  license "MIT"

  depends_on :macos

  def install
    bin.install "obstime"
  end

  service do
    run opt_bin/"obstime"
    keep_alive true
    log_path var/"log/obstime.log"
    error_log_path var/"log/obstime.log"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/obstime --version").strip
  end
end
