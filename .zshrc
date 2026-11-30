# Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"

# fast-syntax-highlighting replaces zsh-syntax-highlighting; loading both does the work twice.
plugins=(git zsh-autosuggestions fast-syntax-highlighting zsh-autocomplete)

# Also runs compinit, so no separate compinit call is needed.
source "$ZSH/oh-my-zsh.sh"

# PATH: typeset -U drops duplicate entries.
typeset -U path PATH
path=(
  /opt/homebrew/opt/rustup/bin   # Homebrew rustup
  "$HOME/.cargo/bin"             # cargo-installed tools
  "$HOME/.local/bin"             # tfm and other user tools
  $path
)
