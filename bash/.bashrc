#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '
echo -ne '\e[5 q'

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/home/olli/google-cloud-sdk/path.bash.inc' ]; then . '/home/olli/google-cloud-sdk/path.bash.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/home/olli/google-cloud-sdk/completion.bash.inc' ]; then . '/home/olli/google-cloud-sdk/completion.bash.inc'; fi


export PATH="$HOME/.local/bin:$PATH"
