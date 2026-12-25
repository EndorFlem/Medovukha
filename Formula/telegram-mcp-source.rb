class TelegramMcpSource < Formula
  desc "Telegram MCP server powered by Telethon"
  homepage "https://github.com/chigwell/telegram-mcp"
  # Managed by scripts/update-telegram-mcp-formula.rb.
  telegram_mcp_upstream_tag = "v3.5.41"
  # telegram_mcp_upstream_revision = "93bf76888acf04e6dd478834a7171e55e548a40d"

  url "https://github.com/chigwell/telegram-mcp/archive/refs/tags/#{telegram_mcp_upstream_tag}.tar.gz"
  version "3.5.41"
  sha256 "7785c9fec35f6972c03a2a7463e4a4bd062033994b4b47e3351e2a280d2889cb"
  license "Apache-2.0"
  revision 1

  # The project must come from this GitHub source archive. The PyPI project
  # named telegram-mcp is unrelated and is explicitly rejected upstream.
  livecheck do
    skip "Version is managed by the Telegram MCP release updater."
  end

  depends_on "uv"

  def install
    # The generator reads and writes the same .env in the user's state directory.
    inreplace "session_string_generator.py", /^load_dotenv\(\)$/, 'load_dotenv(".env")'
    libexec.install "pyproject.toml", "uv.lock", "telegram_mcp", "main.py",
                    "session_string_generator.py", "sanitize.py"

    {
      "telegram-mcp"                  => "main.py",
      "telegram-mcp-generate-session" => "session_string_generator.py",
    }.each do |command_name, script|
      (bin/command_name).write <<~SH
        #!/bin/bash
        set -eu
        umask 077
        state_root="${TELEGRAM_MCP_STATE_DIR:-${XDG_STATE_HOME:-$HOME/.local/state}/telegram-mcp}"
        mkdir -p "$state_root"
        cd "$state_root"
        export UV_PROJECT_ENVIRONMENT="$PWD/venv"
        if [ -f .env ]; then
          export TELEGRAM_ENV_FILE="${TELEGRAM_ENV_FILE-$PWD/.env}"
        fi
        "#{Formula["uv"].opt_bin}/uv" sync --project "#{libexec}" \\
          --frozen --no-dev --python 3.13 --no-install-project --inexact >&2
        exec "$UV_PROJECT_ENVIRONMENT/bin/python" -EsB "#{libexec}/#{script}" "$@"
      SH
      chmod 0755, bin/command_name
    end
  end

  def caveats
    <<~EOS
      Telegram MCP state, session files, and the user .env file live under:
        #{ENV["XDG_STATE_HOME"] || "~/.local/state"}/telegram-mcp

      Create the .env file there with TELEGRAM_API_ID, TELEGRAM_API_HASH, and
      TELEGRAM_SESSION_STRING, or pass those variables from your MCP client.
      For a safer initial setup, consider TELEGRAM_EXPOSED_TOOLS=read-only.

      Generate a session interactively with:
        telegram-mcp-generate-session --qr
    EOS
  end

  test do
    assert_path_exists libexec/"pyproject.toml"
    assert_path_exists bin/"telegram-mcp"
    assert_path_exists bin/"telegram-mcp-generate-session"
    assert_match "chigwell/telegram-mcp", File.read(libexec/"pyproject.toml")
  end
end
