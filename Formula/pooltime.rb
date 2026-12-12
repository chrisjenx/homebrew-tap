# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.8.2/pooltime-1.8.2-aarch64-apple-darwin.tar.gz"
      sha256 "7f18272ef44accf4099408c357540f1849c423ff0814f00be0366c268bf5a718" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.8.2/pooltime-1.8.2-x86_64-apple-darwin.tar.gz"
      sha256 "29c2ffa3dcfcb5797a14cb1028ed63bfc68da0ba76302ae829f180325a7cd044" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.8.2/pooltime-1.8.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9412ca842fe13db1eca76a23fe1659c89f27af5a9eaaf0a046034fdb7d98721c" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.8.2/pooltime-1.8.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "523903fbe30470c0e72d42de44d20005a1e9310e8296bf6aef170289c03b65b6" # sha256 filled by release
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
