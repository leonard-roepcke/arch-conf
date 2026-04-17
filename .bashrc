# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '


# Load Angular CLI autocompletion.
source <(ng completion script)

#my one aliases
alias h='helix'
alias p='python'


alias sun='brightnessctl'
alias supernova='brightnessctl set 100%'
alias blackhole='brightnessctl set 1%'
alias sunset='brightnessctl set 25%-'
alias sunrise='brightnessctl set +25%'
alias bluetooth='blueman-manager'
alias conf='h ~/.bashrc'
# i3lock + Systemaktionen
alias b='i3lock -c 000000'               # Sperren
alias s='systemctl poweroff'   # Herunterfahren
alias r='systemctl reboot'     # Neustart
alias sleep='systemctl suspend' # Schlafmodus
alias ali='h ~/.bashrc'
alias short='h ~/.config/i3/config'
alias l='ls -l'
alias ll='ls -l'
alias la='ls -la'

alias dev='cd ~/dev/inProgress'
alias hex='h ~/.config/helix/config.toml'
alias fit='cd ~/dev/inProgress/fitness-tracker-app/fitnessTracker'
alias tik='cd ~/dev/inProgress/TikTakToeAlthaBeta'
alias cpu='cd ~/dev/inProgress/CPU'


alias wlan='nmtui'
alias exp='npm start -c -- --tunnel'
alias notes='cd ~/Documents/notes'
alias cb='cd ..'
alias us='setxkbmap us'
alias de='setxkbmap de'
alias sticks='lsblk'
c(){
  cd "$*"
}


leet(){
  cd ~/dev/leetcode
  lc login
  lc list -d easy -s todo
}
#git
gg(){
  git add -A
  git commit -m "$*"
  git push
  git pull
}
alias gl='git log --oneline --decorate --graph --all'


export EDITOR='h'

show() {
  if [ ! -f "$1" ]; then
    echo "Fehler: Datei nicht gefunden"
    return 1
  fi

  case "${1,,}" in
    *.md)
      glow "$1"
      ;;
    *.pdf)
      xdg-open "$1"
      ;;
    *)
      echo "Unbekannter Dateityp: $1"
      ;;
  esac
}
