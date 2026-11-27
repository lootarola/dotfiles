STOW_DIR  := $(CURDIR)
TARGET    := $(HOME)
STOW      := stow -v -t $(TARGET) -d $(STOW_DIR)

PACKAGES  := agents aerospace claude codex ghostty nvim rex zsh tmux

SKILLS := $(notdir $(wildcard $(STOW_DIR)/agents/.agents/skills/*))
PACKAGE_DEPS_claude := agents
PACKAGE_DEPS_codex := agents

BREW_DEPS := stow tmux
BREW_CASKS := font-jetbrains-mono

BREW_DEPS_nvim := neovim tree-sitter-cli ripgrep
BREW_DEPS_zsh  := eza zoxide fzf ripgrep bat

BREW_CASKS_aerospace := nikitabobko/tap/aerospace

GIT_DEPS_tmux := https://github.com/tmux-plugins/tpm $(HOME)/.config/tmux/plugins/tpm \
		https://github.com/tmux-plugins/tmux-resurrect $(HOME)/.config/tmux/plugins/tmux-resurrect \
		https://github.com/tmux-plugins/tmux-continuum $(HOME)/.config/tmux/plugins/tmux-continuum

TARGETS_agents    := $(addprefix $(HOME)/.agents/skills/,$(SKILLS))
TARGETS_aerospace := $(HOME)/.config/aerospace/aerospace.toml
TARGETS_claude    := $(HOME)/.claude/CLAUDE.md \
		     $(HOME)/.claude/settings.json \
                     $(HOME)/.claude/statusline-command.sh \
                     $(HOME)/.claude/commands/pr.md \
                     $(HOME)/.claude/commands/commit.md \
                     $(addprefix $(HOME)/.claude/skills/,$(SKILLS))
TARGETS_codex     := $(HOME)/.codex/config.toml \
                     $(HOME)/.codex/AGENTS.md \
                     $(addprefix $(HOME)/.codex/skills/,$(SKILLS))
TARGETS_ghostty   := $(HOME)/.config/ghostty
TARGETS_nvim      := $(HOME)/.config/nvim
TARGETS_rex       := $(HOME)/.config/rex/init.lua
TARGETS_tmux      := $(HOME)/.config/tmux
TARGETS_zsh       := $(HOME)/.zshrc

POST_INSTALL_rex = ("$${REX_BIN:-rex}" config reload && sh $(CURDIR)/scripts/restore-rex-appearance.sh) || echo "Rex setup skipped: enable Remote Control in Rex and rerun make install-rex."

.PHONY: install uninstall install-deps check-brew

define confirm
@printf "$(1) [y/N] "; \
read ans; \
[ "$$ans" = y ] || [ "$$ans" = Y ] || { echo "Aborted."; exit 1; }
endef

define clone_git_deps
@set -- $(1); \
while [ $$# -ge 2 ]; do \
	repo=$$1; dest=$$2; shift 2; \
	if [ ! -d "$$dest" ]; then \
		echo "Cloning $$repo..."; \
		git clone "$$repo" "$$dest"; \
	else \
		echo "$$dest already present, skipping."; \
	fi; \
done
endef

define install_brew_casks
@for dep in $(1); do \
	if ! brew list --cask $$dep >/dev/null 2>&1; then \
		echo "Installing $$dep..."; \
		brew install --cask $$dep || exit $$?; \
	else \
		echo "$$dep already installed."; \
	fi; \
done
endef

install: install-deps
	$(call confirm,This will override existing configuration for all packages.)
	rm -rf $(foreach pkg,$(PACKAGES),$(TARGETS_$(pkg)))
	$(STOW) --restow agents
	$(STOW) --no-folding --restow $(filter-out agents,$(PACKAGES))
	$(call clone_git_deps,$(foreach pkg,$(PACKAGES),$(GIT_DEPS_$(pkg))))
	$(POST_INSTALL_rex)

uninstall:
	$(call confirm,This will remove all package symlinks.)
	$(STOW) -D $(PACKAGES)

install-%: check-brew
	$(call confirm,This will override existing configuration for $(patsubst install-%,%,$@).)
	@for dep in $(BREW_DEPS) $(BREW_DEPS_$(patsubst install-%,%,$@)); do \
		if ! brew list --formula $$dep &>/dev/null; then \
			echo "Installing $$dep..."; \
			brew install $$dep; \
		else \
			echo "$$dep already installed."; \
		fi; \
	done
	$(call install_brew_casks,$(BREW_CASKS) $(BREW_CASKS_$(patsubst install-%,%,$@)))
	rm -rf $(foreach pkg,$(PACKAGE_DEPS_$(patsubst install-%,%,$@)) $(patsubst install-%,%,$@),$(TARGETS_$(pkg)))
	$(if $(filter agents,$(PACKAGE_DEPS_$(patsubst install-%,%,$@)) $(patsubst install-%,%,$@)),$(STOW) --restow agents)
	$(if $(filter-out agents,$(patsubst install-%,%,$@)),$(STOW) --no-folding --restow $(patsubst install-%,%,$@))
	$(call clone_git_deps,$(GIT_DEPS_$(patsubst install-%,%,$@)))
	$(POST_INSTALL_$*)

uninstall-%:
	$(call confirm,This will remove symlinks for $(patsubst uninstall-%,%,$@).)
	$(STOW) -D $(patsubst uninstall-%,%,$@)

install-deps: check-brew
	@for tap in $(BREW_TAPS); do \
		brew tap $$tap 2>/dev/null; \
	done
	@for dep in $(BREW_DEPS) $(foreach pkg,$(PACKAGES),$(BREW_DEPS_$(pkg))); do \
		if ! brew list --formula $$dep &>/dev/null; then \
			echo "Installing $$dep..."; \
			brew install $$dep; \
		else \
			echo "$$dep already installed."; \
		fi; \
	done

	$(call install_brew_casks,$(BREW_CASKS) $(foreach pkg,$(PACKAGES),$(BREW_CASKS_$(pkg))))

check-brew:
	@if ! command -v brew >/dev/null 2>&1; then \
		echo "Homebrew is required. Install it from https://brew.sh and try again."; \
		exit 1; \
	fi
