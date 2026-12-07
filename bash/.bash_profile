# Login shells (Coder terminal, tmux panes) read this instead of ~/.bashrc.
[ -f "$HOME/.profile" ] && . "$HOME/.profile"
case $- in *i*) [ -f "$HOME/.bashrc" ] && . "$HOME/.bashrc" ;; esac
