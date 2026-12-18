ZSH=$HOME/.oh-my-zsh

# Keep PATH free of duplicate entries
typeset -U path PATH

# You can change the theme with another one from https://github.com/robbyrussell/oh-my-zsh/wiki/themes
ZSH_THEME="robbyrussell"

# oh-my-zsh plugins
# (zsh-syntax-highlighting must load after zsh-autosuggestions and before history-substring-search)
plugins=(git gitfast last-working-dir common-aliases zsh-autosuggestions zsh-syntax-highlighting history-substring-search)

# (macOS-only) Prevent Homebrew from reporting - https://github.com/Homebrew/brew/blob/master/docs/Analytics.md
export HOMEBREW_NO_ANALYTICS=1

# Disable warning about insecure completion-dependent directories
ZSH_DISABLE_COMPFIX=true

# Actually load Oh-My-Zsh
source "${ZSH}/oh-my-zsh.sh"
unalias rm # No interactive rm by default (brought by plugins/common-aliases)
unalias lt # we need `lt` for https://github.com/localtunnel/localtunnel

# Load rbenv if installed (to manage your Ruby versions)
# --no-rehash: rbenv's gem hook already rehashes after `gem install` / `bundle install`
type -a rbenv > /dev/null && eval "$(rbenv init - --no-rehash zsh)"

# Python: uv manages Python versions, venvs and tools (https://docs.astral.sh/uv/)
# Its Pythons and `uv tool` executables live in ~/.local/bin (completions come from Homebrew)
export PATH="${HOME}/.local/bin:${PATH}"

# Rails and Ruby uses the local `bin` folder to store binstubs.
# So instead of running `bin/rails` like the doc says, just run `rails`
# Same for `./node_modules/.bin` and nodejs
export PATH="./bin:./node_modules/.bin:${PATH}"

# Store your own aliases in the ~/.aliases file and load the here.
[[ -f "$HOME/.aliases" ]] && source "$HOME/.aliases"

# Encoding stuff for the terminal
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

export BUNDLER_EDITOR=code
export EDITOR="code --wait" # wait for the tab to close (rails credentials:edit, crontab -e, ...)
export VISUAL="$EDITOR"

# Set the OpenSSL configuration file
export OPENSSL_CONF="$HOME/.openssl/openssl.cnf"
