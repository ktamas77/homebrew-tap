class Abledump < Formula
  desc "Flight recorder for Ableton Live: logs what happens in a set as JSON lines"
  homepage "https://github.com/ktamas77/abledump"
  url "https://github.com/ktamas77/abledump/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "e995d84f726ec0067eda74f7b60a5b5c2a69e1b2d9c07c4a69acd1fc26025d23"
  license "MIT"

  depends_on :macos

  def install
    # A remote script is a folder of Python that Live loads itself. The one thing to build is
    # the helper that reads MIDI ports. swiftc comes with Xcode and with the Command Line Tools,
    # and Homebrew builds no formula without one of them.
    system "swiftc", "-O", "abledump/midi.swift", "-o", "abledump/midi-helper"
    pkgshare.install "abledump", "install.sh"
    # Through opt, so the link in Live's User Library still points at the script after an upgrade.
    (bin/"abledump-link").write <<~SH
      #!/bin/sh
      exec sh "#{opt_pkgshare}/install.sh"
    SH
  end

  def caveats
    <<~EOS
      Link the script into Live's User Library:
        abledump-link
      Then restart Live and choose abledump as a Control Surface in
      Settings > Link, Tempo & MIDI.
    EOS
  end

  test do
    assert_match "__version__ = \"#{version}\"", (pkgshare/"abledump/__init__.py").read
    assert_predicate bin/"abledump-link", :executable?
    # The helper reads MIDI ports until it is stopped. Where there is no MIDI, as in Homebrew's
    # test sandbox, it ends with 2. Either way it has started.
    helper = pkgshare/"abledump/midi-helper"
    assert_predicate helper, :executable?
    pid = spawn helper, out: File::NULL
    sleep 1
    if (ended = Process.waitpid2(pid, Process::WNOHANG))
      assert_equal 2, ended[1].exitstatus
    else
      Process.kill("TERM", pid)
    end
  end
end
