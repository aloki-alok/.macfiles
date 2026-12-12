[[ -o interactive && -n $REX_BLOCK ]] || return 0

export STARSHIP_CONFIG="$HOME/.config/rex/starship.toml"
[[ -t 1 ]] && printf '\e]10;#cdd6f4\a\e]11;#1e1e2e\a\e]12;#f5c2e7\a'
autoload -Uz add-zsh-hook
zmodload zsh/datetime
zmodload -F zsh/stat b:zstat

ryu() {
  case $1 in
    studio|arcade|zen) RYU_STYLE=$1 ;;
    *) print 'ryu studio  ·  ryu arcade  ·  ryu zen' ;;
  esac
}

rex_ryu_prompt() {
  local -a profile
  local -x RYU_FACE='(｡•̀ᴗ-)✧'
  if (( ${STARSHIP_CMD_STATUS:-0} != 0 )); then
    RYU_FACE='(╥﹏╥)'
  elif (( ${STARSHIP_DURATION:-0} >= 10000 )); then
    RYU_FACE='(•̀ᴗ•́)و'
  fi
  case $RYU_STYLE in
    arcade|zen) profile=(--profile "$RYU_STYLE") ;;
    *) [[ -n $REX_RYU_TRACK ]] || profile=(--profile quiet) ;;
  esac
  local -x RYU_SONG="$REX_RYU_TRACK"
  if (( COLUMNS < 100 && ${#RYU_SONG} > 23 )); then
    RYU_SONG="${RYU_SONG[1,22]}…"
  fi
  [[ -n $RYU_SONG ]] || unset RYU_SONG
  local -a args=(--terminal-width="$COLUMNS" --keymap="${KEYMAP:-}" --status="${STARSHIP_CMD_STATUS:-}"
    --pipestatus="${STARSHIP_PIPE_STATUS[*]:-}" --cmd-duration="${STARSHIP_DURATION:-}" --jobs="$STARSHIP_JOBS_COUNT")
  local rendered=$(starship prompt "${profile[@]}" "${args[@]}")
  if [[ -n $RYU_SONG && $RYU_STYLE != zen ]]; then
    local limit=$(( COLUMNS + 1 ))
    local COLUMNS=65535
    setopt localoptions nopromptsubst
    local line=${rendered%$'\n'*}
    if [[ $(print -Pr -- "${line}%${limit}(l.wide.fits)") == *wide ]]; then
      unset RYU_SONG
      starship prompt "${profile[@]}" "${args[@]}"
      return
    fi
  fi
  print -rn -- "$rendered"
}

PROMPT='$(rex_ryu_prompt)'
RPROMPT=''

rex_ryu_music() {
  typeset -g REX_RYU_TRACK=''
  [[ $RYU_STYLE != zen && $COLUMNS -ge 76 ]] || return 0
  local cache="${TMPDIR%/}/rex-spotify-$UID"
  local -A info
  local track=''
  local age=61
  if [[ -n $TMPDIR && -O $TMPDIR && -d $TMPDIR ]]; then
    if zstat -H info "$cache" 2>/dev/null; then
      age=$(( EPOCHSECONDS - info[mtime] ))
      (( age < 60 )) && track="$(<"$cache")"
    fi
    if (( age >= 20 )); then
      (
        umask 077
        local temp
        temp=$(mktemp "$cache.XXXXXX") || exit 1
        curl -qfsS --max-time 8 https://alokranjan.me/api/spotify |
          jq -r 'select(.isPlaying == true) | (.title + " · " + .artist) | gsub("[[:cntrl:]]"; "") | .[0:42]' > "$temp"
        mv -f "$temp" "$cache"
      ) </dev/null >/dev/null 2>&1 &!
    fi
  fi
  REX_RYU_TRACK=$track
}

rex_ryu_ready() {
  local result=${STARSHIP_CMD_STATUS:-0} dragon='🐉 ᶻ'
  (( result == 0 || result == 130 )) || dragon='🐉🔥'
  local folder=${PWD:t}
  [[ $PWD == $HOME ]] && folder='~'
  printf '\e]12;#f5c2e7\a\e]2;%s  %s\a' "$dragon" "${folder//[[:cntrl:]]/}"
  rex_ryu_music
}

rex_ryu_busy() {
  local program=${${(z)1}[1]:t}
  [[ $program == (git|claude|codex|ssh|nvim|brew|npm|make|cargo|swift|python|python3|docker|rex|sleep) ]] || program='busy'
  printf '\e]2;🐉  %s\a' "$program"
}

add-zsh-hook precmd rex_ryu_ready
add-zsh-hook preexec rex_ryu_busy
