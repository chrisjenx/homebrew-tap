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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.5.0/pooltime-1.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "85827268fe1cebc7e81e1e2b7ff82bd2104bbd85b2466918083b6274d36102ef" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.5.0/pooltime-1.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "2c43e6921b72cc94a86f4111d61de92aec7384277bc68e2aed5e75d31e645249" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.5.0/pooltime-1.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4cd9c7783a49441db83ce94fdc42b3396a87cf4cb595fe1ed99fe4542401d131" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.5.0/pooltime-1.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "09ff4c7b72a540e2a509f1e6755e05cfa0474642b48845ca95abae10ab4df4d1" # sha256 filled by release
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
