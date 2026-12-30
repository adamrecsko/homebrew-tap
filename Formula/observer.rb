# Published by the Observer release workflow, which fills in url and sha256.
# Changes made in the tap are overwritten by the next release.
class Observer < Formula
  desc "Local OTLP gRPC telemetry debugger for AI agents"
  homepage "https://github.com/adamrecsko/homebrew-tap"
  url "https://github.com/adamrecsko/homebrew-tap/releases/download/v0.10.0/observer-v0.10.0-aarch64-apple-darwin.tar.gz"
  sha256 "0658f7c5921a4bd560bb951db92fd157543dfa3f2be42a56f443f306415cf941"
  license "MIT"

  depends_on arch: :arm64
  # The app needs macOS 26.2 (Info.plist); Homebrew names only major versions.
  depends_on macos: :tahoe

  def install
    # The tarball holds one folder, observer-vX.Y.Z/, and Homebrew has already
    # changed into it, so Observer.app is in the current directory.
    prefix.install "Observer.app"

    # `open` detaches the app from the terminal and reuses a running instance.
    (bin/"observer").write <<~SH
      #!/bin/sh
      exec /usr/bin/open "#{opt_prefix}/Observer.app"
    SH
    chmod 0755, bin/"observer"
  end

  def caveats
    <<~EOS
      Start Observer with `observer`, or open
        #{opt_prefix}/Observer.app
      To keep it in the Dock: right-click its Dock icon, Options, Keep in Dock.

      Observer listens for OTLP gRPC on 127.0.0.1:4317 while its window is
      open. Config and data live in ~/.observer and logs in
      ~/Library/Logs/Observer; `brew uninstall` leaves both.

      If the Status view reports a database layout mismatch after an upgrade,
      quit Observer and delete ~/.observer/db to start over (KL-008).
    EOS
  end

  test do
    assert_path_exists prefix/"Observer.app/Contents/MacOS/observer"
    system "codesign", "--verify", "--strict", prefix/"Observer.app"
  end
end
