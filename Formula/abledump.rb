class Abledump < Formula
  desc "Flight recorder for Ableton Live: logs what happens in a set as JSON lines"
  homepage "https://github.com/ktamas77/abledump"
  url "https://github.com/ktamas77/abledump/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "4d37e3d22abce6c6ee6fe47d8ee95cb02c8aa71512835f4c76ca0b38992f1479"
  license "MIT"

  depends_on :macos

  def install
    # A remote script is a folder of Python that Live loads itself: there is nothing to build.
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
