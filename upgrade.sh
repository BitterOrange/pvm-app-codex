home=$(getent passwd "$PVM_USER" | cut -d: -f6)
echo "[pvm:step] download"
script=$(mktemp)
trap 'rm -f "$script"' EXIT
chmod 644 "$script"
curl -fsSL --retry 3 --retry-all-errors --connect-timeout 20 --max-time 120 https://chatgpt.com/codex/install.sh -o "$script"
echo "[pvm:step] install"
runuser -u "$PVM_USER" -- env HOME="$home" CODEX_NON_INTERACTIVE=1 sh "$script"
rm -f "$script"
ln -sfn "$home/.local/bin/codex" /usr/local/bin/codex
runuser -u "$PVM_USER" -- env HOME="$home" codex --version
