# oh-my-zsh prompt. Colors follow the OS appearance (scripts/appearance):
# dark matches Rex's Merino Dark (and the Neovim merino colorscheme),
# light matches GrokDay.

_grok_dotfiles() {
  if [[ -n ${DOTFILES:-} && -f ${DOTFILES}/scripts/appearance ]]; then
    print -r -- "$DOTFILES"
    return 0
  fi
  if [[ -L $HOME/.zshrc ]]; then
    local link
    link=$(readlink "$HOME/.zshrc")
    [[ $link != /* ]] && link="$HOME/$link"
    print -r -- "$(cd "$(dirname "$link")/.." && pwd)"
    return 0
  fi
  print -r -- "$HOME/Code/vblinden/dotfiles"
}

grok_apply_theme() {
  local force=0
  [[ ${1:-} == --force ]] && force=1
  if (( force == 0 )) && (( SECONDS - ${_grok_theme_checked:--999} < 2 )); then
    return
  fi
  _grok_theme_checked=$SECONDS

  local root mode
  root=$(_grok_dotfiles)
  if [[ -f $root/scripts/appearance ]]; then
    mode=$(sh "$root/scripts/appearance" 2>/dev/null) || mode=dark
  else
    mode=dark
  fi
  [[ $mode == light ]] || mode=dark
  [[ $mode == ${_grok_theme_mode:-} ]] && return
  _grok_theme_mode=$mode

  local accent red amber teal muted lscolors
  local ls_colors
  if [[ $mode == light ]]; then
    # GrokDay user chrome is gray (#444444), not the assistant magenta.
    accent="#444444"
    red="#cd3048"
    amber="#a27612"
    teal="#378e23"
    muted="#767676"
    # Bold black directories (ANSI black), not magenta.
    lscolors="AxExcxdxCxegedabagacad"
    ls_colors="di=1;38;2;38;38;38:ln=1;38;2;47;100;210:so=38;2;10;142;112:pi=38;2;162;118;18:ex=1;38;2;55;142;35:bd=1;38;2;47;100;210:cd=1;38;2;47;100;210:su=1;38;2;205;48;72:sg=1;38;2;162;118;18:tw=1;38;2;55;142;35:ow=1;38;2;162;118;18:or=1;38;2;205;48;72:mi=1;38;2;205;48;72:*.md=38;2;68;68;68:*.json=38;2;162;118;18:*.yml=38;2;162;118;18:*.yaml=38;2;162;118;18:*.toml=38;2;162;118;18:*.php=38;2;68;68;68:*.py=38;2;55;142;35:*.rs=38;2;47;100;210:*.go=38;2;47;100;210:*.ts=38;2;47;100;210:*.tsx=38;2;47;100;210:*.js=38;2;162;118;18:*.jsx=38;2;162;118;18:*.sh=38;2;55;142;35:*.zsh=38;2;55;142;35:*.lua=38;2;47;100;210"
  else
    # Merino Dark (Rex's default theme).
    accent="#58a6ff"
    red="#ff7b72"
    amber="#d29922"
    teal="#3fb950"
    muted="#6e7681"
    lscolors="ExGxfxdxCxgxgxbxbxcxdx"
    ls_colors="di=1;38;2;88;166;255:ln=1;38;2;57;197;207:so=38;2;188;140;255:pi=38;2;210;153;34:ex=1;38;2;63;185;80:bd=1;38;2;57;197;207:cd=1;38;2;57;197;207:su=1;38;2;255;123;114:sg=1;38;2;210;153;34:tw=1;38;2;63;185;80:ow=1;38;2;210;153;34:or=1;38;2;255;123;114:mi=1;38;2;255;123;114:*.md=38;2;177;186;196:*.json=38;2;210;153;34:*.yml=38;2;210;153;34:*.yaml=38;2;210;153;34:*.toml=38;2;210;153;34:*.php=38;2;188;140;255:*.py=38;2;63;185;80:*.rs=38;2;121;192;255:*.go=38;2;121;192;255:*.ts=38;2;121;192;255:*.tsx=38;2;121;192;255:*.js=38;2;210;153;34:*.jsx=38;2;210;153;34:*.sh=38;2;63;185;80:*.zsh=38;2;63;185;80:*.lua=38;2;121;192;255"
  fi

  # folder  on branch*  ›
  PROMPT="%B%F{${accent}}%1~%f%b"
  PROMPT+='$(git_prompt_info)'
  PROMPT+=" %(?:%F{${accent}}:%F{${red}})%1{›%}%f "

  ZSH_THEME_GIT_PROMPT_PREFIX=" %F{${muted}}on %B%F{${accent}}"
  ZSH_THEME_GIT_PROMPT_SUFFIX='%f%b'
  ZSH_THEME_GIT_PROMPT_DIRTY="%b %F{${amber}}%1{*%}%f"
  ZSH_THEME_GIT_PROMPT_CLEAN="%b %F{${teal}}%1{·%}%f"

  export CLICOLOR=1
  export LSCOLORS="$lscolors"
  export LS_COLORS="$ls_colors"
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd grok_apply_theme
grok_apply_theme
