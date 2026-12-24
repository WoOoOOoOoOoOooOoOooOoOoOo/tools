#!/usr/bin/env bash
# scriptdeck - a userscript-style manager for the terminal (Debian + Termux)
# Layout:  ~/.scriptdeck/scripts/<category>/<subcategory>/<script file | project dir>
set -u
VERSION="0.1.0"
DECK="${SCRIPTDECK_HOME:-$HOME/.scriptdeck}"
SCRIPTS="$DECK/scripts" CONF="$DECK/config" LOGS="$DECK/logs"
BACKUPS="$DECK/backups" CACHE="$DECK/cache"
SELF="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/$(basename "${BASH_SOURCE[0]}")"

# ---------------------------------------------------------------- core
if [ -t 1 ]; then R=$'\e[31m' G=$'\e[32m' Y=$'\e[33m' B=$'\e[36m' N=$'\e[0m'
else R='' G='' Y='' B='' N=''; fi
info(){ printf '%s[*]%s %s\n' "$B" "$N" "$*" >&2; }
ok(){   printf '%s[+]%s %s\n' "$G" "$N" "$*" >&2; }
warn(){ printf '%s[!]%s %s\n' "$Y" "$N" "$*" >&2; }
err(){  printf '%s[x]%s %s\n' "$R" "$N" "$*" >&2; }
log(){  printf '%s %s\n' "$(date '+%F %T')" "$*" >>"$LOGS/deck.log"; }
have(){ command -v "$1" >/dev/null 2>&1; }
ask(){ local a; [ -t 0 ] || return 1; read -r -p "$1 [y/N] " a; [[ $a == [yY]* ]]; }
is_termux(){ [ -n "${TERMUX_VERSION:-}" ] || [[ ${PREFIX:-} == *com.termux* ]]; }
safe_name(){ [[ $1 =~ ^[A-Za-z0-9][A-Za-z0-9._-]*$ ]]; }

init(){
  mkdir -p "$SCRIPTS" "$CONF" "$LOGS" "$BACKUPS" "$CACHE"
  touch "$CONF/disabled" "$CONF/settings"
}
get(){ # get KEY DEFAULT   (settings are parsed, never sourced)
  local v; v=$(sed -n "s/^$1=//p" "$CONF/settings" | tail -n1); printf '%s' "${v:-$2}"
}
put(){
  local t="$CONF/settings.tmp"
  grep -v "^$1=" "$CONF/settings" >"$t"; echo "$1=$2" >>"$t"; mv "$t" "$CONF/settings"
}

# ---------------------------------------------------------------- dependencies
pkg_name(){ # command -> package
  if is_termux; then
    case $1 in
      python3|pip) echo python;; node|npm) echo nodejs;; lua) echo lua54;;
      gcc|g++|cc) echo clang;; go) echo golang;; *) echo "$1";;
    esac
  else
    case $1 in
      python3) echo python3;; pip) echo python3-pip;; node) echo nodejs;;
      lua) echo lua5.4;; php) echo php-cli;; gcc|cc) echo gcc;;
      go) echo golang-go;; *) echo "$1";;
    esac
  fi
}
pkg_install(){
  local p
  for p in "$@"; do
    [[ $p =~ ^[A-Za-z0-9][A-Za-z0-9.+_-]*$ ]] || { err "bad package name: $p"; return 1; }
  done
  info "installing: $*"; log "install $*"
  if is_termux; then pkg install -y "$@"; return; fi
  local s=()
  if [ "$(id -u)" -ne 0 ]; then
    have sudo || { err "need root or sudo to install: $*"; return 1; }
    s=(sudo)
  fi
  "${s[@]}" apt-get install -y "$@" ||
    { "${s[@]}" apt-get update && "${s[@]}" apt-get install -y "$@"; }
}
allow_install(){
  case $(get AUTO_INSTALL yes) in
    yes) return 0;; ask) ask "Install $1?";; *) return 1;;
  esac
}
need_cmd(){
  have "$1" && return 0
  local p; p=$(pkg_name "$1")
  allow_install "$p" || { err "missing command: $1 (package $p)"; return 1; }
  pkg_install "$p"; hash -r
  have "$1" || { err "still missing: $1"; return 1; }
}
venv_ready(){
  [ -x "$DECK/venv/bin/pip" ] && return 0
  need_cmd python3 || return 1
  python3 -m venv "$DECK/venv" 2>/dev/null && return 0
  is_termux || { allow_install python3-venv && pkg_install python3-venv; }
  rm -rf "$DECK/venv"; python3 -m venv "$DECK/venv"
}
lang_install(){ # lang_install pip|npm|cpan NAME
  local kind=$1 m=$2
  [[ $m =~ ^[A-Za-z0-9@][A-Za-z0-9._:/@=-]*$ ]] || { err "bad module name: $m"; return 1; }
  case $kind in
    pip)  venv_ready && "$DECK/venv/bin/pip" install -q "$m";;
    npm)  need_cmd node && need_cmd npm && npm install --silent --prefix "$DECK/node" "$m";;
    cpan) need_cmd perl && need_cmd cpanm && cpanm -q -l "$DECK/perl" "$m";;
  esac
}
lang_has(){
  case $1 in
    pip)  [ -x "$DECK/venv/bin/pip" ] && "$DECK/venv/bin/pip" show "${2%%=*}" >/dev/null 2>&1;;
    npm)  local n=$2; [[ $n == ?*@* ]] && n=${n%@*}; [ -d "$DECK/node/node_modules/$n" ];;
    cpan) PERL5LIB="$DECK/perl/lib/perl5" perl -e '(my $f="$ARGV[0].pm")=~s{::}{/}g; require $f' "$2" 2>/dev/null;;
  esac
}

# ---------------------------------------------------------------- metadata
# Header lines look like:  # @name X   or   // @deps curl jq
meta(){ # meta FILE KEY
  head -n 40 "$1" 2>/dev/null | tr -d '\r' |
    sed -n -E "s,^[[:space:]]*(#|//|--)[[:space:]]*@$2[[:space:]]+(.*)$,\2,p" | head -n1
}
is_project(){ [ -d "$1" ] && [ -f "$1/deck.conf" ]; }
header_file(){ if is_project "$1"; then echo "$1/deck.conf"; else echo "$1"; fi; }
entry_file(){
  is_project "$1" || { echo "$1"; return; }
  local e; e=$(meta "$1/deck.conf" entry)
  [[ -n $e && $e != /* && $e != *..* ]] || { err "bad @entry in $1/deck.conf"; return 1; }
  echo "$1/$e"
}
lang_of(){
  case $1 in
    *.sh|*.bash) echo sh;; *.py) echo py;; *.js|*.mjs|*.cjs) echo js;; *.pl) echo pl;;
    *.rb) echo rb;; *.lua) echo lua;; *.php) echo php;; *.go) echo go;;
    *.c) echo c;; *.cpp|*.cc) echo cpp;; *) echo unknown;;
  esac
}
interp(){
  case $1 in
    sh) echo bash;; py) echo python3;; js) echo node;; pl) echo perl;; rb) echo ruby;;
    lua) echo lua;; php) echo php;; go) echo go;; c) echo gcc;; cpp) echo g++;; *) return 1;;
  esac
}
resolve_deps(){ # resolve_deps ITEM
  local h m k lang f rc=0; h=$(header_file "$1"); f=$(entry_file "$1") || return 1
  lang=$(lang_of "$f")
  local c; c=$(interp "$lang") || { err "unsupported type: $f"; return 1; }
  need_cmd "$c" || return 1
  local -a list
  read -ra list <<<"$(meta "$h" deps)"
  for m in "${list[@]}"; do need_cmd "$m" || rc=1; done
  for k in pip npm cpan; do
    read -ra list <<<"$(meta "$h" "$k")"
    for m in "${list[@]}"; do
      lang_has "$k" "$m" && continue
      allow_install "$k:$m" && lang_install "$k" "$m" || { err "missing $k module $m"; rc=1; }
    done
  done
  return $rc
}

# ---------------------------------------------------------------- auto fix
backup(){
  local d="$BACKUPS/$(date +%Y%m%d-%H%M%S)-$$"
  mkdir -p "$d" && cp -p "$1" "$d/" && info "backup: $d/$(basename "$1")"
}
fix_file(){ # mechanical repairs only, then a syntax check
  local f=$1 lang sb='' changed=0; lang=$(lang_of "$f")
  [ -f "$f" ] || { err "no such file: $f"; return 1; }
  [ "$lang" = unknown ] && return 0
  local bom=0 crlf=0 shebang=0
  [ "$(head -c3 "$f" | od -An -tx1 | tr -d ' \n')" = efbbbf ] && bom=1
  grep -q $'\r$' "$f" && crlf=1
  case $lang in
    sh) sb='#!/usr/bin/env bash';; py) sb='#!/usr/bin/env python3';;
    js) sb='#!/usr/bin/env node';; pl) sb='#!/usr/bin/env perl';;
    rb) sb='#!/usr/bin/env ruby';;
  esac
  [ -n "$sb" ] && ! head -n1 "$f" | sed 's/^\xEF\xBB\xBF//' | grep -q '^#!' && shebang=1
  if (( bom || crlf || shebang )); then
    backup "$f" || return 1
    (( bom ))  && sed -i '1s/^\xEF\xBB\xBF//' "$f" && { ok "removed BOM"; changed=1; }
    (( crlf )) && sed -i 's/\r$//' "$f" && { ok "converted CRLF to LF"; changed=1; }
    if (( shebang )); then
      { echo "$sb"; cat "$f"; } >"$CACHE/fix.tmp" && cat "$CACHE/fix.tmp" >"$f" &&
        { ok "added shebang"; changed=1; }
    fi
  fi
  [ -n "$sb" ] && [ ! -x "$f" ] && chmod +x "$f" && ok "set executable bit"
  syntax_check "$f"
}
syntax_check(){
  local f=$1 lang c; lang=$(lang_of "$f"); c=$(interp "$lang") || return 0
  have "$c" || { warn "no $c yet, syntax check skipped"; return 0; }
  case $lang in
    sh)  bash -n "$f";;
    py)  python3 -c 'import sys; compile(open(sys.argv[1],"rb").read(), sys.argv[1], "exec")' "$f";;
    js)  node --check "$f";;
    pl)  PERL5LIB="$DECK/perl/lib/perl5" perl -c "$f" >/dev/null 2>"$CACHE/pl.chk" ||
           { cat "$CACHE/pl.chk" >&2; grep -q "Can't locate" "$CACHE/pl.chk"; };;
    rb)  ruby -c "$f" >/dev/null;;
    php) php -l "$f" >/dev/null;;
    *)   return 0;;
  esac || { err "syntax error in $f (needs a manual fix)"; return 1; }
  if [ "$lang" = sh ] && [ "$(get LINT off)" = on ]; then
    need_cmd shellcheck && shellcheck -S warning "$f" || true
  fi
}

# ---------------------------------------------------------------- toggles
off(){ grep -qxF -- "$1" "$CONF/disabled"; }
toggle(){ # toggle KEY   (cat:x  sub:x/y  item:x/y/z)
  if off "$1"; then
    grep -vxF -- "$1" "$CONF/disabled" >"$CONF/disabled.tmp"; mv "$CONF/disabled.tmp" "$CONF/disabled"
  else echo "$1" >>"$CONF/disabled"; fi
}
enabled(){ # enabled cat/sub/name : item and both parents must be on
  local c s n; IFS=/ read -r c s n <<<"$1"
  ! off "cat:$c" && ! off "sub:$c/$s" && ! off "item:$1"
}
mark(){ if off "$1"; then printf '%s[off]%s' "$R" "$N"; else printf '%s[on ]%s' "$G" "$N"; fi; }
items(){ # all item ids
  local p
  for p in "$SCRIPTS"/*/*/*; do
    [ -f "$p" ] || is_project "$p" || continue
    echo "${p#"$SCRIPTS"/}"
  done
}
find_item(){ # accepts full id, file name, or name without extension
  local q=$1 i n; local -a hit=()
  while read -r i; do
    n=${i##*/}
    [ "$i" = "$q" ] && { echo "$i"; return 0; }
    [[ $n == "$q" || ${n%.*} == "$q" ]] && hit+=("$i")
  done < <(items)
  (( ${#hit[@]} == 1 )) && { echo "${hit[0]}"; return 0; }
  (( ${#hit[@]} )) && err "ambiguous: ${hit[*]}" || err "not found: $q"
  return 1
}

# ---------------------------------------------------------------- run
exec_file(){ # exec_file FILE args...
  local f=$1 lang bin; shift; lang=$(lang_of "$f")
  case $lang in
    sh) bash "$f" "$@";;
    py) local py=python3; [ -x "$DECK/venv/bin/python" ] && py="$DECK/venv/bin/python"; "$py" "$f" "$@";;
    js) NODE_PATH="$DECK/node/node_modules" node "$f" "$@";;
    pl) PERL5LIB="$DECK/perl/lib/perl5" perl "$f" "$@";;
    rb) ruby "$f" "$@";; lua) lua "$f" "$@";; php) php "$f" "$@";;
    go) go run "$f" "$@";;
    c|cpp) bin="$CACHE/$(printf '%s' "$f" | cksum | cut -d' ' -f1).bin"
       "$(interp "$lang")" -O2 -Wall -o "$bin" "$f" && "$bin" "$@";;
    *) err "cannot run $f"; return 1;;
  esac
}
missing_module(){ # read stderr log, offer to install what it names
  local e=$1 k='' m=''
  m=$(sed -n "s/.*No module named '\([^'.]*\).*/\1/p" "$e" | head -n1); [ -n "$m" ] && k=pip
  if [ -z "$m" ]; then
    m=$(sed -n "s/.*Cannot find module '\([^'./][^']*\)'.*/\1/p" "$e" | head -n1); [ -n "$m" ] && k=npm
  fi
  if [ -z "$m" ]; then
    m=$(sed -n "s/.*Can't locate \([A-Za-z0-9_\/]*\)\.pm.*/\1/p" "$e" | head -n1); m=${m//\//::}
    [ -n "$m" ] && k=cpan
  fi
  [ -n "$k" ] || return 1
  # Guessed names can be typos or malicious look-alikes, so this always asks.
  warn "script wants $k module '$m' (not declared in its header)"
  ask "Install it? Check the name first." && lang_install "$k" "$m"
}
run_item(){
  local id=$1 p f rc; shift
  enabled "$id" || { err "$id is toggled off"; return 1; }
  p="$SCRIPTS/$id"; f=$(entry_file "$p") || return 1
  [ "$(get AUTO_FIX on)" = on ] && { fix_file "$f" || return 1; }
  resolve_deps "$p" || return 1
  local e="$CACHE/stderr.$$"
  log "run $id"
  { exec_file "$f" "$@" 2>&1 1>&3 | tee "$e" >&2; rc=${PIPESTATUS[0]}; } 3>&1
  log "exit $rc $id"
  if (( rc )); then
    err "$id exited with code $rc"
    if missing_module "$e" && ask "Run again?"; then rm -f "$e"; run_item "$id" "$@"; return; fi
  fi
  rm -f "$e"; return "$rc"
}
trigger(){ # trigger shell|cd : run enabled items with a matching @run-at
  local ev=$1 id h m
  while read -r id <&4; do
    h=$(header_file "$SCRIPTS/$id")
    [ "$(meta "$h" run-at)" = "$ev" ] || continue
    enabled "$id" || continue
    m=$(meta "$h" match); m=${m/#\~/$HOME}
    # shellcheck disable=SC2053
    [ -z "$m" ] || [[ $PWD == $m ]] || continue
    run_item "$id"
  done 4< <(items)
}
hook(){ # add to ~/.bashrc:  eval "$(scriptdeck hook)"
  cat <<EOF
__sd_last=""
__sd_hook(){
  local rc=\$?
  if [ "\$PWD" != "\$__sd_last" ]; then __sd_last=\$PWD; bash $(printf '%q' "$SELF") trigger cd; fi
  return \$rc
}
case ";\${PROMPT_COMMAND:-};" in *";__sd_hook;"*) ;; *) PROMPT_COMMAND="__sd_hook\${PROMPT_COMMAND:+;\$PROMPT_COMMAND}";; esac
bash $(printf '%q' "$SELF") trigger shell
EOF
}

# ---------------------------------------------------------------- create / add
template(){ # template FILE NAME
  local f=$1 n=$2 l c='#'; l=$(lang_of "$f")
  case $l in js|go|c|cpp|php) c='//';; lua) c='--';; esac
  {
    case $l in sh) echo '#!/usr/bin/env bash';; py) echo '#!/usr/bin/env python3';;
      js) echo '#!/usr/bin/env node';; pl) echo '#!/usr/bin/env perl';;
      rb) echo '#!/usr/bin/env ruby';; php) echo '<?php';; esac
    printf '%s ==DeckScript==\n%s @name %s\n%s @version 0.1\n%s @deps\n%s @run-at manual\n%s ==/DeckScript==\n' \
      "$c" "$c" "$n" "$c" "$c" "$c" "$c"
    case $l in
      sh) printf 'set -u\necho "hello from %s"\n' "$n";;
      py) printf 'print("hello from %s")\n' "$n";;
      js) printf 'console.log("hello from %s");\n' "$n";;
      pl) printf 'use strict;\nuse warnings;\nprint "hello from %s\\n";\n' "$n";;
      rb) printf 'puts "hello from %s"\n' "$n";;
      lua) printf 'print("hello from %s")\n' "$n";;
      php) printf 'echo "hello from %s\\n";\n' "$n";;
      go) printf 'package main\nimport "fmt"\nfunc main() { fmt.Println("hello from %s") }\n' "$n";;
      c|cpp) printf '#include <stdio.h>\nint main(void) { puts("hello from %s"); return 0; }\n' "$n";;
    esac
  } >"$f"
}
new_item(){ # new small|medium|large cat sub name lang
  local size=${1:-} cat=${2:-} sub=${3:-} name=${4:-} l=${5:-sh} d x
  for x in "$cat" "$sub" "$name"; do
    safe_name "$x" || { err "usage: new small|medium|large CATEGORY SUB NAME [lang]"; return 1; }
  done
  interp "$l" >/dev/null || { err "lang must be: sh py js pl rb lua php go c cpp"; return 1; }
  d="$SCRIPTS/$cat/$sub"; mkdir -p "$d"
  case $size in
    small)
      [ -e "$d/$name.$l" ] && { err "already exists"; return 1; }
      template "$d/$name.$l" "$name"; chmod +x "$d/$name.$l"; ok "created $cat/$sub/$name.$l";;
    medium|large)
      d="$d/$name"; [ -e "$d" ] && { err "already exists"; return 1; }
      mkdir -p "$d/lib" "$d/tests"
      template "$d/main.$l" "$name"
      printf '# @name %s\n# @version 0.1\n# @entry main.%s\n# @deps\n# @run-at manual\n' "$name" "$l" >"$d/deck.conf"
      printf '# %s\n\nRun: `scriptdeck run %s`\n' "$name" "$name" >"$d/README.md"
      printf '#!/usr/bin/env bash\n# exit non-zero to fail\ncd "$(dirname "$0")/.." && [ -f main.%s ]\n' "$l" >"$d/tests/smoke.sh"
      if [ "$size" = large ]; then
        mkdir -p "$d/bin" "$d/modules" "$d/config" "$d/docs" "$d/data"
        printf 'data/\n*.log\n__pycache__/\nnode_modules/\n' >"$d/.gitignore"
        printf 'KEY=value\n' >"$d/config/example.conf"
        have git && git -C "$d" init -q
      fi
      ok "created $size project $cat/$sub/$name";;
    *) err "size must be small, medium or large"; return 1;;
  esac
}
add_item(){ # add FILE|https-URL [cat] [sub]  : review, install switched OFF
  local src=${1:-} tmp="$CACHE/add.$$" n c s
  [ -n "$src" ] || { err "usage: add FILE|URL [category] [sub]"; return 1; }
  n=${src%%\?*}; n=${n##*/}
  safe_name "$n" || { err "unsafe file name: $n"; return 1; }
  [ "$(lang_of "$n")" != unknown ] || { err "unsupported type: $n"; return 1; }
  case $src in
    https://*) need_cmd curl && curl -fsSL --proto '=https' -o "$tmp" "$src" || return 1;;
    http://*)  err "refusing plain http"; return 1;;
    *) cp "$src" "$tmp" || return 1;;
  esac
  c=${2:-$(meta "$tmp" category)}; s=${3:-$(meta "$tmp" sub)}; c=${c:-misc}; s=${s:-general}
  safe_name "$c" && safe_name "$s" || { err "bad category name"; rm -f "$tmp"; return 1; }
  info "deps: $(meta "$tmp" deps) | pip: $(meta "$tmp" pip) | npm: $(meta "$tmp" npm) | run-at: $(meta "$tmp" run-at)"
  head -n 30 "$tmp" | cat -v >&2
  ask "Install $n ($(wc -l <"$tmp") lines) into $c/$s?" || { rm -f "$tmp"; warn cancelled; return 1; }
  [ -e "$SCRIPTS/$c/$s/$n" ] && backup "$SCRIPTS/$c/$s/$n"
  mkdir -p "$SCRIPTS/$c/$s" && mv "$tmp" "$SCRIPTS/$c/$s/$n" && chmod +x "$SCRIPTS/$c/$s/$n"
  off "item:$c/$s/$n" || toggle "item:$c/$s/$n"
  ok "installed, switched OFF. Read it, then: scriptdeck toggle $c/$s/$n"
}

# ---------------------------------------------------------------- menu
pick_menu(){ # pick_menu PATH   ('' = categories, cat = subs, cat/sub = items)
  local at=$1 i a b p key; local -a names
  while true; do
    names=()
    for p in "$SCRIPTS${at:+/$at}"/*; do
      [ -e "$p" ] || continue
      if [[ $at == */* ]]; then [ -f "$p" ] || is_project "$p" || continue; else [ -d "$p" ] || continue; fi
      names+=("${p##*/}")
    done
    printf '\n%s== %s ==%s\n' "$B" "${at:-categories}" "$N"
    (( ${#names[@]} )) || echo "  (empty)"
    if [ -n "$at" ] && { off "cat:${at%%/*}" || { [[ $at == */* ]] && off "sub:$at"; }; }; then
      warn "a parent is off, so nothing in here will run"
    fi
    i=1
    for a in "${names[@]}"; do
      if [ -z "$at" ]; then key="cat:$a"; elif [[ $at == */* ]]; then key="item:$at/$a"; else key="sub:$at/$a"; fi
      printf ' %2d) %s %s\n' "$i" "$(mark "$key")" "$a"; i=$((i+1))
    done
    if [[ $at == */* ]]; then echo " N=run  tN=toggle  fN=fix  eN=edit  b=back"
    else echo " N=open  tN=toggle  b=back"; fi
    read -r -p "> " a || return 0
    case $a in
      b|q|'') return 0;;
      [tfe][0-9]*|[0-9]*)
        b=${a#[tfe]}; [[ $b =~ ^[0-9]{1,4}$ ]] && b=$((10#$b)) && (( b>=1 && b<=${#names[@]} )) || { warn "no such number"; continue; }
        p=${at:+$at/}${names[b-1]}
        case $a in
          t*) if [ -z "$at" ]; then toggle "cat:$p"; elif [[ $at == */* ]]; then toggle "item:$p"; else toggle "sub:$p"; fi;;
          f*) [[ $at == */* ]] && fix_file "$(entry_file "$SCRIPTS/$p")";;
          e*) [[ $at == */* ]] && "${EDITOR:-nano}" "$(entry_file "$SCRIPTS/$p")";;
          *)  if [[ $at == */* ]]; then run_item "$p"; else pick_menu "$p"; fi;;
        esac;;
      *) warn "unknown choice";;
    esac
  done
}
settings_menu(){
  local a
  while true; do
    printf '\n%s== settings ==%s\n 1) AUTO_FIX     %s\n 2) AUTO_INSTALL %s\n 3) LINT         %s\n b) back\n' \
      "$B" "$N" "$(get AUTO_FIX on)" "$(get AUTO_INSTALL yes)" "$(get LINT off)"
    read -r -p "> " a || return 0
    case $a in
      1) [ "$(get AUTO_FIX on)" = on ] && put AUTO_FIX off || put AUTO_FIX on;;
      2) case $(get AUTO_INSTALL yes) in yes) put AUTO_INSTALL ask;; ask) put AUTO_INSTALL no;; *) put AUTO_INSTALL yes;; esac;;
      3) [ "$(get LINT off)" = on ] && put LINT off || put LINT on;;
      b|q|'') return 0;;
    esac
  done
}
main_menu(){
  local a size c s n l
  while true; do
    printf '\n%s### scriptdeck %s ###%s\n 1) Browse / toggle / run\n 2) New script or project\n 3) Add from file or URL\n 4) Settings\n 5) Doctor\n q) Quit\n' "$G" "$VERSION" "$N"
    read -r -p "> " a || return 0
    case $a in
      1) pick_menu "";;
      2) read -r -p "size (small/medium/large): " size; read -r -p "category: " c
         read -r -p "subcategory: " s; read -r -p "name: " n
         read -r -p "lang (sh py js pl rb lua php go c cpp) [sh]: " l
         new_item "$size" "$c" "$s" "$n" "${l:-sh}";;
      3) read -r -p "file path or https URL: " n; add_item "$n";;
      4) settings_menu;;
      5) doctor;;
      q) return 0;;
    esac
  done
}

# ---------------------------------------------------------------- tools
doctor(){
  local c id n=0 bad=0
  info "platform: $(is_termux && echo Termux || echo 'Debian/Linux'), bash $BASH_VERSION"
  for c in bash sed grep tar curl git python3 node perl ruby lua php go gcc shellcheck cpanm; do
    if have "$c"; then ok "$c"; else warn "$c not installed"; fi
  done
  while read -r id <&4; do
    n=$((n+1)); syntax_check "$(entry_file "$SCRIPTS/$id")" || bad=$((bad+1))
  done 4< <(items)
  info "$n items checked, $bad with errors"
  (( bad == 0 ))
}
self_install(){ # copy to PATH with a shebang that works on this system
  local bin src="$DECK/scriptdeck.sh"
  if is_termux; then bin="$PREFIX/bin"; else bin="$HOME/.local/bin"; fi
  mkdir -p "$bin"
  [ "$SELF" -ef "$src" ] || cp "$SELF" "$src"
  printf '#!%s\nexec %q %q "$@"\n' "$(command -v bash)" "$(command -v bash)" "$src" >"$bin/scriptdeck"
  chmod +x "$bin/scriptdeck"
  ok "installed: $bin/scriptdeck"
  [[ :$PATH: == *":$bin:"* ]] || warn "add to PATH: export PATH=\"$bin:\$PATH\""
}
usage(){
  cat <<EOF
scriptdeck $VERSION
  (no args)                      menu
  install                        put 'scriptdeck' on your PATH
  new small|medium|large CAT SUB NAME [lang]
  add FILE|URL [CAT] [SUB]       review and install (starts OFF)
  list                           all items with state
  run NAME [args]                fix, check deps, run
  toggle CAT | CAT/SUB | CAT/SUB/FILE
  fix NAME|FILE                  repair and syntax check
  deps NAME                      install what it declares
  test NAME                      run a project's tests/*.sh
  hook                           shell hook for @run-at shell|cd
  doctor                         check tools and all scripts
EOF
}

main(){
  init
  local cmd=${1:-menu} id k t rc=0; (( $# )) && shift
  case $cmd in
    menu) main_menu;;
    install) self_install;;
    new) new_item "$@";;
    add) add_item "$@";;
    list) while read -r id; do
            if enabled "$id"; then printf '%s[on ]%s %s\n' "$G" "$N" "$id"
            else printf '%s[off]%s %s\n' "$R" "$N" "$id"; fi
          done < <(items);;
    run) id=$(find_item "${1:-}") || return 1; shift; run_item "$id" "$@";;
    toggle) k=${1:-}
      [ -n "$k" ] && [[ $k != *..* && -e $SCRIPTS/$k ]] || { err "no such category or item: $k"; return 1; }
      case $k in */*/*) k="item:$k";; */*) k="sub:$k";; *) k="cat:$k";; esac
      toggle "$k"; echo "$k $(mark "$k")";;
    fix) if [ -f "${1:-}" ]; then fix_file "$1"; else id=$(find_item "${1:-}") || return 1; fix_file "$(entry_file "$SCRIPTS/$id")"; fi;;
    deps) id=$(find_item "${1:-}") || return 1; resolve_deps "$SCRIPTS/$id";;
    test) id=$(find_item "${1:-}") || return 1
      for t in "$SCRIPTS/$id"/tests/*.sh; do
        [ -f "$t" ] || { warn "no tests"; break; }
        if bash "$t"; then ok "pass ${t##*/}"; else err "fail ${t##*/}"; rc=1; fi
      done; return $rc;;
    trigger) trigger "${1:-shell}";;
    hook) hook;;
    doctor) doctor;;
    help|-h|--help) usage;;
    *) usage; return 1;;
  esac
}
main "$@"
