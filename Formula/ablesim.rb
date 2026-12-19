class Ablesim < Formula
  desc "3D Ableton Push in the browser that plays along with a Live Set, for OBS"
  homepage "https://github.com/ktamas77/ablesim"
  url "https://github.com/ktamas77/ablesim/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "f8ebf9a4ca4ade45b653a3ec93c1bf54a3e17389f536fb9c4ec6cd3bd3432a28"
  license "MIT"

  depends_on "node"

  def install
    # The bridge and the page it serves: plain files, nothing to build, three.js is in vendor.
    libexec.install "server.js", "state.js", "index.html", "demo.jsonl", "package.json", "vendor"
    (bin/"ablesim").write <<~SH
      #!/bin/sh
      exec "#{formula_opt_bin("node")}/node" "#{libexec}/server.js" "$@"
    SH
  end

  service do
    run opt_bin/"ablesim"
    keep_alive true
    log_path var/"log/ablesim.log"
    error_log_path var/"log/ablesim.log"
  end

  def caveats
    <<~EOS
      Start the bridge, then open http://127.0.0.1:9101/ in a browser or as an OBS browser source:
        ablesim
      abledump finds it through ~/abledump/config.json:
        {"host": "127.0.0.1", "port": 9100}
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/ablesim --version").strip
  end
end
