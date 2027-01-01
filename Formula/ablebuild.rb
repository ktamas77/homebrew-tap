class Ablebuild < Formula
  desc "Rebuilds an Ableton Live performance in Arrangement View from an abledump log"
  homepage "https://github.com/ktamas77/ablebuild"
  url "https://github.com/ktamas77/ablebuild/archive/refs/tags/v0.2.2.tar.gz"
  sha256 "9786b14959905e8a0e2b4884a106c9473d5940a9ea8d9b51e266a7095e5d84a1"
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
