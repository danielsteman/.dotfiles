# ~/.zshrc

# -------------------------------------------------------------
# 1) Powerlevel10k instant prompt (keep near top of .zshrc)
# -------------------------------------------------------------
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# -------------------------------------------------------------
# 2) Source all configs in ~/.zshrc.d
# -------------------------------------------------------------
for rcfile in $HOME/.zshrc.d/*.zsh; do
  [ -r "$rcfile" ] && source "$rcfile"
done


# opencode
export PATH=/Users/danielsteman/.opencode/bin:$PATH

# Added by Windsurf
export PATH="/Users/danielsteman/.codeium/windsurf/bin:$PATH"

export SOPS_AGE_KEY_FILE=~/.config/sops/age/keys.txt

export AWS_PROFILE=AdministratorAccess-348513603635

# Nix Claude Code + Omnigent runners: host allowlist forwards NODE_EXTRA_CA_CERTS, not NIX_SSL_CERT_FILE.
if [ -n "${NIX_SSL_CERT_FILE:-}" ] && [ -z "${NODE_EXTRA_CA_CERTS:-}" ]; then
  export NODE_EXTRA_CA_CERTS="$NIX_SSL_CERT_FILE"
fi
