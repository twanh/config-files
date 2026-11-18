# Note: .zshrc is stored in ~/.config/.zshrc instead of ~/.zshrc 
# Therefore a symlink is created with `ln -s ~/.config/.zshrc ~/.zshrc` 

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH Path to your oh-my-zsh installation.  export ZSH="/home/twanh/.oh-my-zsh"
# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/robbyrussell/oh-my-zsh/wiki/Themes
ZSH_THEME="robbyrussell"

export HALLO=123
# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in ~/.oh-my-zsh/themes/
# If set to an empty array, this variable will have no effect.  ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )
# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to automatically update without prompting.
# DISABLE_UPDATE_PROMPT="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS=true

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in ~/.oh-my-zsh/plugins/*
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
    git
    colorize
    debian
    cp
    npm
    nvm
    pip
    python
    virtualenv
 #   zsh-syntax-highlighting
    golang
    docker
    docker-compose
)

source $HOME/.oh-my-zsh/oh-my-zsh.sh
# ROBYRUSSEL_RIGHT_PROMPT_ELEMENTS=(status virtualenv)

# Make WSL start in ~
# cd ~ 

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# Add neovim to the path
export PATH="$PATH:/opt/nvim-linux-x86_64/bin"


# Add firefox dev to the path
export PATH=/opt/firefox/firefox:$PATH

# Update the GOPATH to also include the code folder
# export GOROOT=$GOROOT:~/code/go
#export GOPATH=$GOPATH:~/code/go

# ENABLE AFTER GO IS INSTALLED
# Add go the path
export PATH=/usr/local/go/bin:$HOME/bin:$PATH
export GOPATH=$HOME/go
export PATH=$PATH:$GOROOT/bin:$GOPATH/bin

# Add to the PATH
export PATH=/home/twanh/.local/bin:$PATH

# Add TexLive to path
export PATH=/usr/local/texlive/2021/bin/x86_64-linux:$PATH
# Add TexLive to man path
export MANPATH=/usr/local/texlive/2021/texmf-dist/doc/man:$MANPATH


# Add my custom scripts to the path
export PATH=~/bin/scripts:$PATH

#DENO
export DENO_INSTALL="/home/twanh/.deno"
export PATH="$DENO_INSTALL/bin:$PATH"

# Set NVIM as default editor
# export EDITOR=~/bin/nvim/nvim.appimage
export EDITOR=nvim

# Venv wrapper
export WORKON_HOME=~/.virtualenvs
#export VIRTUALENVWRAPPER_PYTHON=/usr/local/bin/python
#export VIRTUALENVWRAPPER_PYTHON=/usr/bin/python3
#export VIRTUALENVWRAPPER_VIRTUALENV=/usr/local/bin/virtualenv

alias activate='source .venv/bin/activate'

# source /usr/local/bin/virtualenvwrapper.sh
# clear

# Have fzf ignore gitignore files 
# export FZF_DEFAULT_COMMAND='ag --hidden --ignore .git -g ""'
# export FZF_DEFAULT_COMMAND='ag -g ""'

# NPM 
export PATH=~/.npm-global/bin:$PATH

# Bitwarden completion
# eval "$(bw completion --shell zsh); compdef _bw bw;"

export LANG=en_US.UTF-8
export LC_CTYPE=en_US.UTF-8


# Some nice aliases

alias cc="cd ~/.config/"
alias c="code ."
alias cn="cd ~/Dropbox/notes/"
alias cw="cd ~/workspace/"

alias ll="ls -l"
alias la="ls -la"

# Make sudo work :)
#alias sudo="nocorrect sudo \t "
# Github aliases
alias cgh='cd ~/github/' # cd into the github directory
alias gss='git status' # gs is an program/command
alias ga='git add'
alias gau='git add -u'
alias gc='git commit'
alias gcm='git commit -m'
alias gpsh='git push'
# Only add files that are already ready to be commited
alias gac='git add -u $(git diff --name-only --cached)'

# Proton vpn
alias proton="sudo protonvpn"
alias pinit="sudo protonvpn init"
alias pconn="sudo protonvpn connect" 
alias pst="sudo protonvpn status"

# Dropbox
alias drb="~/.dropbox-dist/dropboxd"
# Todo.txt
alias t='todo.sh'
alias tll='todo.sh list'
alias ta="todo.sh add" 

# TMUX
# export TERM="xterm-256color"
alias tmux="TERM=screen-256color-bce tmux -2"
alias tmux='tmux -2'

# TMUX shortcuts
alias tmn='tmux -2 -u new'
alias tma='tmux -2 -u attach -t'
alias tmls``='tmux -2 ls'

# Tmuxinator shortcuts

alias tstart='tmuxinator start'

# Alias for nvim
alias nvd='nvim .'
alias nv='nvim'
# Edit the nvim init.vim (config)
alias nvc='nvim ~/.config/nvim/init.vim' 
# Edit the zshrc
alias nvz='nvim ~/.zshrc'
# Edit the kitty/alactritty config
alias nvk-'nvim ~/.config/kitty/kitty.conf'
alias nva='nvim ~/.config/alacritty/alacritty.yml'
# Edit the tmux config
alias nvt='nvim ~/.tmux.conf'
# Edit notes
export NOTESDIR='/home/twanh/Dropbox/notes/notes/'
alias nvn='nvim $NOTESDIR' 

# Homebrew
echo 'eval $(/home/linuxbrew/.linuxbrew/bin/brew shellenv)' >> /home/twanh/.zprofile
#eval $(/home/linuxbrew/.linuxbrew/bin/brew shellenv)

# Docker
alias dcc='docker-compose'

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# Maven
export M2_HOME=~/opt/apache-maven-3.9.9
export PATH=$M2_HOME/bin:$PATH

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/home/twanh/workspace/thesis/thesis-advent-of-agents/google-cloud-sdk/path.zsh.inc' ]; then . '/home/twanh/workspace/thesis/thesis-advent-of-agents/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/home/twanh/workspace/thesis/thesis-advent-of-agents/google-cloud-sdk/completion.zsh.inc' ]; then . '/home/twanh/workspace/thesis/thesis-advent-of-agents/google-cloud-sdk/completion.zsh.inc'; fi

[[ "$TERM_PROGRAM" == "kiro" ]] && . "$(kiro --locate-shell-integration-path zsh)"

# opencode
export PATH=/home/twanh/.opencode/bin:$PATH
eval "$(uv generate-shell-completion zsh)"
