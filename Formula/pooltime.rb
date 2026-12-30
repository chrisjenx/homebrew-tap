# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.86.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "60145e085045070984bfbf55305ecafc0d08cb67434c59ca87cf12802f789c0e"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.86.0/pooltime-1.86.0-aarch64-apple-darwin.tar.gz"
    sha256 "7c046eadfa4d64ba95274aac7ab414f7b6ec73214612139c301ef7097d1741ef" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.86.0/pooltime-1.86.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "07d333d77f804ca1afc1337b2c1182c97358e062f9496dfdbaa81d418230f43e" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.86.0/pooltime-1.86.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b05fb6dc0a852d0e4e7039c0c5072fb8af45bdcb30834b730b1968b3657ef86c" # sha256 filled by release
    end
  end

  def install
    bin.install "pooltime"
  end

  def caveats
    <<~EOS
      Finish with the setup wizard (accounts, background service, Claude Code profiles):
        pooltime setup

      Run the daemon either with `pooltime service install` (what `pooltime setup` offers)
      or with `brew services start pooltime`, not both: they would compete for the same port.

      Recommended on macOS, for notifications that open the dashboard when clicked:
        brew install terminal-notifier
    EOS
  end

  service do
    run [opt_bin/"pooltime", "serve"]
    keep_alive true
    log_path var/"log/pooltime.log"
    error_log_path var/"log/pooltime.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pooltime --version")
  end
end
