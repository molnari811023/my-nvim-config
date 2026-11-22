# Neovim & Development PATH and Environment Additions for ~/.bashrc

# User local bin
export PATH="$HOME/.local/bin:$PATH"

# Neovim Mason LSPs, formatters, and provider bin paths
export PATH="$HOME/.local/share/nvim/mason/bin:$HOME/.local/share/gem/ruby/3.3.0/bin:$HOME/.local/share/gem/ruby/3.4.0/bin:$HOME/.local/share/perl5/bin:$HOME/.local/share/go/bin:$PATH"

# Perl provider local environment
export PERL5LIB="$HOME/.local/share/perl5/lib/perl5${PERL5LIB:+:$PERL5LIB}"
export PERL_MM_OPT="INSTALL_BASE=$HOME/.local/share/perl5"
export PERL_MB_OPT="--install_base $HOME/.local/share/perl5"

# Default Editor
export EDITOR="nvim"
export VISUAL="nvim"

# Aliases
alias v="nvim"
alias vim="nvim"
