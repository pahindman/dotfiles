# Use this optional file to set a machine-specific list of packages to stow
-include local_stow.mk

HOME_PKGS ?= bash git kanata neovim readline screen tmux vim
BIN_PKGS  ?= screen-bin

.PHONY: stow unstow restow dry-run

stow:
	@if [ -n "$(strip $(HOME_PKGS))" ]; then \
		stow -S -v -t ~ $(HOME_PKGS); \
	fi
	@if [ -n "$(strip $(BIN_PKGS))" ]; then \
		stow -S -v -t ~/.local $(BIN_PKGS); \
	fi

unstow:
	@if [ -n "$(strip $(HOME_PKGS))" ]; then \
		stow -D -v -t ~ $(HOME_PKGS); \
	fi
	@if [ -n "$(strip $(BIN_PKGS))" ]; then \
		stow -D -v -t ~/.local $(BIN_PKGS); \
	fi

restow:
	@if [ -n "$(strip $(HOME_PKGS))" ]; then \
		stow -R -v -t ~ $(HOME_PKGS); \
	fi
	@if [ -n "$(strip $(BIN_PKGS))" ]; then \
		stow -R -v -t ~/.local $(BIN_PKGS); \
	fi

dry-run:
	@if [ -n "$(strip $(HOME_PKGS))" ]; then \
		stow -n -v -t ~ $(HOME_PKGS); \
	fi
	@if [ -n "$(strip $(BIN_PKGS))" ]; then \
		stow -n -v -t ~/.local $(BIN_PKGS); \
	fi
