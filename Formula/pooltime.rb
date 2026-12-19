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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.29.0/pooltime-1.29.0-aarch64-apple-darwin.tar.gz"
      sha256 "3b20ad3faba5a172bce852da08d0d39d278ce7802af62025e66262de4aa48084" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.29.0/pooltime-1.29.0-x86_64-apple-darwin.tar.gz"
      sha256 "06525c3d5b1445632be13accd53472fee80956b6c5e332dc6410c2cbd58ce853" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.29.0/pooltime-1.29.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f11a45ff480adb422f87a6dd83967ab2e718753ef043cc3332fe246031d24168" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.29.0/pooltime-1.29.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e7812bc04f045ed1e571750ba2cdf4d62d90ea942eb86383fbdf514a1fa2a1d4" # sha256 filled by release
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
