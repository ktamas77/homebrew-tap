class Abledump < Formula
  desc "Flight recorder for Ableton Live: logs what happens in a set as JSON lines"
  homepage "https://github.com/ktamas77/abledump"
  url "https://github.com/ktamas77/abledump/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "0c5026b333b82acd28f268afd25dc7b8be381ebfced169a2f77f922ae2a8e8ec"
  license "MIT"

  depends_on :macos

  def install
    # A remote script is a folder of Python that Live loads itself. The one thing to build is
    # the helper that reads MIDI ports, which abledump has from 0.6.0 on.
    if File.exist?("abledump/midi.swift")
      system "swiftc", "-O", "abledump/midi.swift", "-o", "abledump/midi-helper"
    end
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
  end
end
