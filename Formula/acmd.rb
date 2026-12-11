class Acmd < Formula
  desc "Run AI coding agents and terminals as sessions you reach from any machine"
  homepage "https://github.com/brettmostert/homebrew-tap"
  version "0.128.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe

    on_arm do
      url "https://github.com/brettmostert/homebrew-tap/releases/download/agent-command-v#{version}/acmd-#{version}-darwin-arm64.tar.gz"
      sha256 "35438b61ac99d8815245d7ab37bf9771e9a65c4a08af9a03f38a418cae00d2cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brettmostert/homebrew-tap/releases/download/agent-command-v#{version}/acmd-#{version}-linux-arm64.tar.gz"
      sha256 "12b0f2c9cafc21af9afaa4b0524f6816940a59b43df3f819bb33f7aebc9b51eb"
    end
    on_intel do
      url "https://github.com/brettmostert/homebrew-tap/releases/download/agent-command-v#{version}/acmd-#{version}-linux-amd64.tar.gz"
      sha256 "33d261001461a662bd9ffceb0707c6de9461ea90d0ff3046672f57bbffa78ca3"
    end
  end

  # Upgrading from the app's cask from before it used this formula: the old
  # cask linked these to the acmd inside the app.
  link_overwrite "bin/acmd", "bin/agent-command"

  def install
    bin.install "bin/acmd", "bin/agent-command"
    # The speech engine, which acmd finds in ../libexec. MLX looks for its
    # shaders next to it.
    libexec.install "libexec/acmd-speech", "libexec/mlx.metallib" if OS.mac?
  end

  # No acmd init here: Homebrew runs install steps with HOME set to a
  # throwaway folder, so it would set up nothing, and it would stop the
  # service you have. acmd sets itself up the first time it runs.

  def caveats
    <<~EOS
      acmd sets itself up the first time it runs: it adds the Claude Code hooks,
      saves your login shell's environment and installs the service that runs
      acmd's daemon, from boot on Linux and WSL2 and from login on macOS. Run
      any acmd command, or open the app, to start it. `acmd init` does the same
      by hand, and is safe to run again. WSL2 needs systemd turned on for the
      service ([boot] systemd=true in /etc/wsl.conf).

      Upgrades need nothing more: within a minute the daemon restarts on the
      new version by itself, and sessions keep running.

      Before `brew uninstall acmd`, run `acmd uninstall`: it ends sessions,
      removes the service and the hooks.
    EOS
  end

  test do
    assert_match "agent-command #{version}", shell_output("#{bin}/acmd version")
  end
end
