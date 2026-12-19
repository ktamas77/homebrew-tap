class Ablebuild < Formula
  desc "Rebuilds an Ableton Live performance in Arrangement View from an abledump log"
  homepage "https://github.com/ktamas77/ablebuild"
  url "https://github.com/ktamas77/ablebuild/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "ca667c7eaa2bd2e8a25d107a43c1ae04569d12dbb3f8fe1a22ee4545218abcd9"
  license "MIT"

  uses_from_macos "python"

  def install
    # One file of Python that needs only the standard library, from 3.9 on: there is nothing to build.
    bin.install "ablebuild.py" => "ablebuild"
  end

  def caveats
    <<~EOS
      Rebuild a performance from an abledump log and the set you saved after it:
        ablebuild ~/abledump/LOG.jsonl SET.als
      It writes "<set name> (rebuilt).als" next to the set and never changes the set.
    EOS
  end

  test do
    assert_equal "ablebuild #{version}", shell_output("#{bin}/ablebuild --version").strip
  end
end
