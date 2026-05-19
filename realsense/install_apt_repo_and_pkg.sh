#!/usr/bin/env bash
set -euo pipefail

run_shell() {
	echo "RUN $*"
	bash -o pipefail -c "$*"
}

confirm() {
	local prompt="${1:-Continue?}"

	echo
	read -r -p "$prompt [Y/n] " answer

	case "$answer" in
	"" | y | Y | yes | YES)
		return 0
		;;
	*)
		echo "Aborted."
		return 1
		;;
	esac
}

run_shell 'sudo mkdir -p /etc/apt/keyrings'

run_shell 'curl -sSf https://librealsense.realsenseai.com/Debian/librealsenseai.asc |
	gpg --dearmor |
	sudo tee /etc/apt/keyrings/librealsenseai.gpg >/dev/null'

run_shell 'echo "deb [signed-by=/etc/apt/keyrings/librealsenseai.gpg] https://librealsense.realsenseai.com/Debian/apt-repo $(lsb_release -cs) main" |
	sudo tee /etc/apt/sources.list.d/librealsense.list'

if confirm "Do you want to update apt and install librealsense packages?"; then
	run_shell 'sudo apt-get update'
	run_shell 'sudo apt-get install -y librealsense2-dkms librealsense2-utils'
fi
