#!/usr/bin/env bash

# mimi is a nice cat

# github : https://github.com/MohssineX

# Copyright (C) 2026 Mohssine <https://github.com/MohssineX>

# install.sh
#
# Installs TilawaPlayer so it can be started from any terminal with the
# "tilawa" command - no virtual environment and no "cd" into the repo.
#
# Usage :
#   ./install.sh              install for the current user
#   sudo ./install.sh         install system-wide
#   ./install.sh --uninstall  remove the installation

set -e

REPO_URL="https://github.com/AhmedAl-Bahrawy/TilawaPlayer.git"
REQUIRED_MINIAUDIO="miniaudio>=1.71"

MARKER_BEGIN="# >>> TilawaPlayer >>>"
MARKER_END="# <<< TilawaPlayer <<<"

COLOR_GREEN="\033[32m"
COLOR_YELLOW="\033[33m"
COLOR_RED="\033[31m"
COLOR_RESET="\033[0m"

info() { printf "${COLOR_GREEN}[INFO]${COLOR_RESET} %b\n" "$1" ; }
warn() { printf "${COLOR_YELLOW}[WARN]${COLOR_RESET} %b\n" "$1" ; }
err()  { printf "${COLOR_RED}[ERROR]${COLOR_RESET} %b\n" "$1" >&2 ; }

# ------------------------------------------------------------------
# Install locations : system-wide when run as root, user-level otherwise
# ------------------------------------------------------------------

if [ "$(id -u)" -eq 0 ] ; then
    INSTALL_DIR="/usr/local/share/tilawaplayer"
    BIN_DIR="/usr/local/bin"
    IS_ROOT="1"
else
    INSTALL_DIR="${HOME}/.local/share/tilawaplayer"
    BIN_DIR="${HOME}/.local/bin"
    IS_ROOT="0"
fi

# ------------------------------------------------------------------
# Uninstall mode
# ------------------------------------------------------------------

if [ "${1:-}" = "--uninstall" ] ; then

    rm -f "${BIN_DIR}/tilawa"
    rm -rf "${INSTALL_DIR}"

    for rc_file in "${HOME}/.bashrc" "${HOME}/.zshrc" ; do
        if [ -f "$rc_file" ] ; then
            sed -i "/${MARKER_BEGIN}/,/${MARKER_END}/d" "$rc_file" 2>/dev/null || true
        fi
    done

    info "TilawaPlayer has been removed."
    info "The 'miniaudio' Python package was left installed (remove it with : python3 -m pip uninstall miniaudio)."
    exit 0

fi

# ------------------------------------------------------------------
# Checks
# ------------------------------------------------------------------

if ! command -v python3 >/dev/null 2>&1 ; then
    err "python3 is not installed. Please install Python 3 first."
    exit 1
fi

# ------------------------------------------------------------------
# Locate the source files (from this checkout, or clone the repo)
# ------------------------------------------------------------------

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd)" || SCRIPT_DIR=""

if [ -f "${SCRIPT_DIR}/src/main.py" ] ; then
    SRC_DIR="${SCRIPT_DIR}/src"
else
    # Running from a pipe (curl ... | bash) : download the sources first
    if ! command -v git >/dev/null 2>&1 ; then
        err "git is not installed and the source files were not found next to this script."
        err "Install git first, or clone the repository and run ./install.sh from inside it."
        exit 1
    fi

    TMP_DIR="$(mktemp -d)"
    trap 'rm -rf "$TMP_DIR"' EXIT

    info "Downloading the ${REPO_URL} source files..."
    git clone --depth 1 "$REPO_URL" "${TMP_DIR}/TilawaPlayer" >/dev/null 2>&1 || {
        err "Failed to clone ${REPO_URL} [Check your internet connection and try again]"
        exit 1
    }

    SRC_DIR="${TMP_DIR}/TilawaPlayer/src"
fi

if [ ! -f "${SRC_DIR}/main.py" ] ; then
    err "Could not find the player source files (src/main.py is missing)."
    exit 1
fi

# ------------------------------------------------------------------
# Copy the player files to the install directory
# ------------------------------------------------------------------

info "Installing the ${INSTALL_DIR} application files..."
rm -rf "${INSTALL_DIR}"
mkdir -p "${INSTALL_DIR}"
cp "${SRC_DIR}"/*.py "${INSTALL_DIR}/"

# ------------------------------------------------------------------
# Install the Python dependency (miniaudio) without any venv
# ------------------------------------------------------------------

if python3 -c "import miniaudio" >/dev/null 2>&1 ; then
    info "The 'miniaudio' dependency is already installed."
else
    info "Installing the 'miniaudio' dependency..."

    if ! python3 -m pip --version >/dev/null 2>&1 ; then
        err "pip is not available for python3. Please install it first (e.g. 'sudo apt install python3-pip' or 'sudo dnf install python3-pip')."
        exit 1
    fi

    if [ "$IS_ROOT" -eq 1 ] ; then
        pip_variants=("$REQUIRED_MINIAUDIO" "--break-system-packages $REQUIRED_MINIAUDIO")
    else
        pip_variants=("--user $REQUIRED_MINIAUDIO" "--user --break-system-packages $REQUIRED_MINIAUDIO")
    fi

    installed="0"

    for variant in "${pip_variants[@]}" ; do
        if python3 -m pip install $variant ; then
            if python3 -c "import miniaudio" >/dev/null 2>&1 ; then
                info "The 'miniaudio' dependency was installed successfully."
                installed="1"
                break
            fi
        else
            warn "That installation attempt failed, trying the next one..."
        fi
    done

    if [ "$installed" -ne 1 ] ; then
        err "Failed to install 'miniaudio'. Please install it manually with :"
        err "    python3 -m pip install --user ${REQUIRED_MINIAUDIO}"
        exit 1
    fi
fi

# ------------------------------------------------------------------
# Make sure the installed copy actually starts
# ------------------------------------------------------------------

( cd "${INSTALL_DIR}" && python3 -c "import main" ) || {
    err "The installed player failed to start. Please report this problem."
    exit 1
}

# ------------------------------------------------------------------
# Create the "tilawa" command
# ------------------------------------------------------------------

mkdir -p "${BIN_DIR}"
LAUNCHER="${BIN_DIR}/tilawa"

if [ "$IS_ROOT" -eq 1 ] ; then
    exec_path="${INSTALL_DIR}/main.py"
else
    exec_path='$HOME/.local/share/tilawaplayer/main.py'
fi

cat > "${LAUNCHER}" << EOF
#!/bin/sh
# TilawaPlayer launcher (created by install.sh)
exec python3 "${exec_path}" "\$@"
EOF

chmod +x "${LAUNCHER}"

# ------------------------------------------------------------------
# Make sure the command directory is on PATH (user installs only)
# ------------------------------------------------------------------

if [ "$IS_ROOT" -eq 0 ] ; then

    case ":${PATH}:" in
        *":${BIN_DIR}:"*) ;;
        *)
            rc_file="${HOME}/.bashrc"
            case "$(basename "${SHELL:-/bin/bash}")" in
                zsh) rc_file="${HOME}/.zshrc" ;;
            esac

            if ! grep -q "${MARKER_END}" "$rc_file" 2>/dev/null ; then
                {
                    printf '\n%s\n' "$MARKER_BEGIN"
                    printf 'export PATH="%s:$PATH"\n' "$BIN_DIR"
                    printf '%s\n' "$MARKER_END"
                } >> "$rc_file" 2>/dev/null || warn "Could not update ${rc_file} automatically."
            fi

            warn "Run 'source ${rc_file}' or open a new terminal, then type : tilawa"
        ;;
    esac

fi

# ------------------------------------------------------------------
# Done
# ------------------------------------------------------------------

info "TilawaPlayer has been installed successfully!"
info "Start it from any terminal with : tilawa"
info "Downloaded audio files are saved in the directory you run the command from."
