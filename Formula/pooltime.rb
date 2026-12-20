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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.36.0/pooltime-1.36.0-aarch64-apple-darwin.tar.gz"
      sha256 "216ba2f4f66c38d632c94cd4e822194d3fdac7df95a910f77a803fd76c7b2d30" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.36.0/pooltime-1.36.0-x86_64-apple-darwin.tar.gz"
      sha256 "1712184f74852b32432ad45f93353a86496f8875a8b5f1a5ec0ec65c89811203" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.36.0/pooltime-1.36.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5e7feb193862254091fbec4a5d41d84a472007938bfe41ba5fbd05cac07b2430" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.36.0/pooltime-1.36.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "104f3f4bf2b8dce822c3abe32624a97782eb59a3aba921f3ba00c113efa9aa0d" # sha256 filled by release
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
