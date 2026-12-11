class Obstime < Formula
  desc "Pause Siri / Apple Intelligence while OBS Studio runs on macOS"
  homepage "https://github.com/ktamas77/obstime"
  url "https://github.com/ktamas77/obstime/releases/download/v0.1.2/obstime-v0.1.2-macos-universal.tar.gz"
  sha256 "be7704c51b6f62e766259d50c1c573e7bdcc6707e2856df6bcd86b928f0f8e09"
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
