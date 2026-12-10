#!/usr/bin/env bash
# Compatibility entry point.
#
# The installer now lives in init (https://github.com/4ngel2769/init). This
# script only fetches it and hands the arguments over, so the old curl URL keeps
# working:
#
#   bash <(curl -fsSL https://raw.githubusercontent.com/4ngel2769/os-configs/main/bootstrap.sh)
#   wget -qO- .../bootstrap.sh | bash
#
# Environment:
#   INIT_REPO      GitHub repository that publishes init (default 4ngel2769/init)
#   INIT_VERSION   "latest" or a tag such as v0.2.0 (default latest)
#   INIT_URL       Full binary URL; overrides the two above
#   INIT_BIN_DIR   Where to keep the binary (default ~/.local/bin)
set -euo pipefail

_msg() { printf '[bootstrap] %s\n' "$*" >&2; }

_repo="${INIT_REPO:-4ngel2769/init}"
_version="${INIT_VERSION:-latest}"
_bin_dir="${INIT_BIN_DIR:-${HOME}/.local/bin}"
_bin="${_bin_dir}/init"

case "$(uname -m)" in
x86_64 | amd64) _arch=amd64 ;;
aarch64 | arm64) _arch=arm64 ;;
*)
    _msg "unsupported architecture: $(uname -m) (init ships linux amd64 and arm64)"
    exit 1
    ;;
esac

if [[ -z "${INIT_URL:-}" ]]; then
    _url="https://github.com/${_repo}/releases/${_version}/download/init-linux-${_arch}"
else
    _url="${INIT_URL}"
fi

if [[ ! -x "${_bin}" ]]; then
    _msg "fetching init from ${_url}"
    mkdir -p "${_bin_dir}"
    _tmp="$(mktemp "${_bin_dir}/.init-XXXXXX")"
    trap 'rm -f "${_tmp}"' EXIT
    if command -v curl &>/dev/null; then
        curl -fL --retry 3 -o "${_tmp}" "${_url}"
    elif command -v wget &>/dev/null; then
        wget -qO "${_tmp}" "${_url}"
    else
        _msg "curl or wget is required"
        exit 1
    fi
    chmod +x "${_tmp}"
    mv "${_tmp}" "${_bin}"
    trap - EXIT
fi

# Map the old flags onto init where an equivalent exists. Nothing is silently
# dropped: a flag without an equivalent is named.
_args=()
for _arg in "$@"; do
    case "${_arg}" in
    --auto)
        _msg "--auto has no equivalent: init always shows its choices before running"
        ;;
    --skip-dotfiles)
        _msg "--skip-dotfiles is not needed: init only deploys the dotfiles you select"
        ;;
    --skip-postlogin | --skip-reboot)
        _msg "${_arg} has no equivalent: init never reboots or logs you out"
        ;;
    *)
        _args+=("${_arg}")
        ;;
    esac
done

exec "${_bin}" "${_args[@]}"
