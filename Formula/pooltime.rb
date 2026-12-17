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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.14.0/pooltime-1.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "f05a76322e7ce26af19de8f05020553470af1b50e20175d404dc4687679a2265" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.14.0/pooltime-1.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "1446c001e57e01e8f208f0654681f373a896b131cde3e7b643cd4cba119a49fd" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.14.0/pooltime-1.14.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cf91a3985b9f808b463edd9c87199c8a1d34266f28acb5bda2273c2016b8dd27" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.14.0/pooltime-1.14.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "128f13f360190c5d1dc7002ddc9f35aafad141e5f334cd76f2c6d5855da97b4c" # sha256 filled by release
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
