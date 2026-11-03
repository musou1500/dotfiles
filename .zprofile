# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/bin" ] ; then
    PATH="$HOME/bin:$PATH"
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/.local/bin" ] ; then
    PATH="$HOME/.local/bin:$PATH"
fi

export GOBIN="${GOBIN:-$HOME/go/bin}"
export PATH="$PATH:/usr/local/go/bin:/snap/bin:$GOBIN"
