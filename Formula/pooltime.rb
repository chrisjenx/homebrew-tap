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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.35.0/pooltime-1.35.0-aarch64-apple-darwin.tar.gz"
      sha256 "d0bb0910ad7c5304e29419617c4f2b7afc75487cf184f530a7f01e7cbb9514f4" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.35.0/pooltime-1.35.0-x86_64-apple-darwin.tar.gz"
      sha256 "0e87449275349137234c012a18f36bccd9312c57529a194214f6c9c7f728ef1b" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.35.0/pooltime-1.35.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f7b96b9682c467822ba06e624c2dde3e7dee6d383f44cb0843ab48c9245aae3c" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.35.0/pooltime-1.35.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b94afed44588d29a1ced3b0e33276034abe14ae7037a4184ec9753c114c797ca" # sha256 filled by release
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
