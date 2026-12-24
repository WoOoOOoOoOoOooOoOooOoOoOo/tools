#!/usr/bin/env bash
# @name addon-maker
# @version 1.0
# @category dev
# @sub tools
# @description Build a new scriptdeck add-on by answering questions
# @run-at manual
set -u

usage(){
  cat <<EOF
addon-maker [options]     (anything you leave out is asked)
  -n NAME     add-on name          -c CATEGORY   -s SUBCATEGORY
  -d TEXT     description          -l LANG       sh py js pl rb lua
  -t TYPE     file | project       -o DIR        output folder
  -D "cmds"   commands needed      -P "pkgs"     pip modules
  -N "pkgs"   npm modules          -r WHEN       manual | shell | cd
  -m GLOB     folder pattern for cd trigger
  -y          accept defaults, ask nothing
EOF
}
die(){ echo "[x] $*" >&2; exit 1; }

name='' cat='' sub='' desc='' lang='' type='' out='' deps='' pips='' npms='' when='' match='' yes=0
while getopts 'n:c:s:d:l:t:o:D:P:N:r:m:yh' o; do
  case $o in
    n) name=$OPTARG;; c) cat=$OPTARG;; s) sub=$OPTARG;; d) desc=$OPTARG;;
    l) lang=$OPTARG;; t) type=$OPTARG;; o) out=$OPTARG;; D) deps=$OPTARG;;
    P) pips=$OPTARG;; N) npms=$OPTARG;; r) when=$OPTARG;; m) match=$OPTARG;;
    y) yes=1;; h) usage; exit 0;; *) usage; exit 1;;
  esac
done

ask(){ # ask VAR "question" default regex
  local var=$1 q=$2 def=$3 re=$4 val=${!1}
  while true; do
    if [ -z "$val" ]; then
      if (( yes )); then val=$def
      else
        printf '%s%s: ' "$q" "${def:+ [$def]}"
        read -r val || die "cancelled"
        val=${val:-$def}
      fi
    fi
    [[ $val =~ $re ]] && break
    (( yes )) && die "invalid or missing value: $q"
    echo "[!] not valid, try again"; val=''
  done
  printf -v "$var" '%s' "$val"
}

word='^[A-Za-z0-9][A-Za-z0-9._-]*$'
list='^[A-Za-z0-9._+@:/= -]*$'
defout="$HOME/addons"
[ -d "$HOME/tools/add-ons" ] && defout="$HOME/tools/add-ons"   # your repo clone, if any
defout=${ADDON_DIR:-$defout}

ask name  "Name"                        ""        "$word"
ask cat   "Category"                    "misc"    "$word"
ask sub   "Subcategory"                 "general" "$word"
ask desc  "Description"                 "$name add-on" '^[^[:cntrl:]]+$'
ask lang  "Language (sh py js pl rb lua)" "sh"    '^(sh|py|js|pl|rb|lua)$'
ask type  "Type (file/project)"         "file"    '^(file|project)$'
ask deps  "Commands needed (space separated)" ""  "$list"
[ "$lang" = py ] && ask pips "pip modules" "" "$list"
[ "$lang" = js ] && ask npms "npm modules" "" "$list"
ask when  "Run when (manual/shell/cd)"  "manual"  '^(manual|shell|cd)$'
[ "$when" = cd ] && ask match "Folder pattern, e.g. ~/projects/*" "" '^[^[:cntrl:]]*$'
ask out   "Save to folder"              "$defout" '^[^[:cntrl:]]+$'
out=${out/#\~/$HOME}

c='#'; case $lang in js) c='//';; lua) c='--';; esac
header(){
  echo "$c ==DeckScript=="
  echo "$c @name $name"
  echo "$c @version 0.1"
  echo "$c @category $cat"
  echo "$c @sub $sub"
  echo "$c @description $desc"
  [ -n "$deps" ] && echo "$c @deps $deps"
  [ -n "$pips" ] && echo "$c @pip $pips"
  [ -n "$npms" ] && echo "$c @npm $npms"
  echo "$c @run-at $when"
  [ -n "$match" ] && echo "$c @match $match"
  echo "$c ==/DeckScript=="
}

body(){ # starter code with -h and argument handling
  case $lang in
    sh) cat <<EOF
set -u
usage(){ echo "usage: $name [-h] [args]"; }
main(){
  case \${1:-} in -h|--help) usage; return 0;; esac
  echo "$name: \$# argument(s)"
  # your code here
}
main "\$@"
EOF
;;
    py) cat <<EOF
import argparse


def main():
    p = argparse.ArgumentParser(prog="$name")
    p.add_argument("args", nargs="*")
    a = p.parse_args()
    print(f"$name: {len(a.args)} argument(s)")
    # your code here


if __name__ == "__main__":
    main()
EOF
;;
    js) cat <<EOF
"use strict";

function main(args) {
  if (args.includes("-h") || args.includes("--help")) {
    console.log("usage: $name [-h] [args]");
    return;
  }
  console.log(\`$name: \${args.length} argument(s)\`);
  // your code here
}

main(process.argv.slice(2));
EOF
;;
    pl) cat <<EOF
use strict;
use warnings;

if (@ARGV && \$ARGV[0] =~ /^(-h|--help)\$/) { print "usage: $name [-h] [args]\n"; exit 0; }
printf "$name: %d argument(s)\n", scalar @ARGV;
# your code here
EOF
;;
    rb) cat <<EOF
if %w[-h --help].include?(ARGV[0])
  puts "usage: $name [-h] [args]"
  exit 0
end
puts "$name: #{ARGV.size} argument(s)"
# your code here
EOF
;;
    lua) cat <<EOF
if arg[1] == "-h" or arg[1] == "--help" then
  print("usage: $name [-h] [args]")
  os.exit(0)
end
print("$name: " .. #arg .. " argument(s)")
-- your code here
EOF
;;
  esac
}
shebang(){
  case $lang in
    sh) echo '#!/usr/bin/env bash';; py) echo '#!/usr/bin/env python3';;
    js) echo '#!/usr/bin/env node';; pl) echo '#!/usr/bin/env perl';;
    rb) echo '#!/usr/bin/env ruby';; lua) echo '#!/usr/bin/env lua';;
  esac
}

mkdir -p "$out" || die "cannot create $out"
if [ "$type" = file ]; then
  target="$out/$name.$lang"
  [ -e "$target" ] && die "already exists: $target"
  { shebang; header; body; } >"$target" || die "write failed"
  chmod +x "$target"
  main=$target
else
  target="$out/$name"
  [ -e "$target" ] && die "already exists: $target"
  mkdir -p "$target/lib" "$target/tests" || die "cannot create $target"
  main="$target/main.$lang"
  { shebang; body; } >"$main"; chmod +x "$main"
  { header; echo "$c @entry main.$lang"; } | sed "s,^$c,#," >"$target/deck.conf"
  printf '# %s\n\n%s\n\nRun: `scriptdeck run %s`\n' "$name" "$desc" "$name" >"$target/README.md"
  cat >"$target/tests/smoke.sh" <<EOF
#!/usr/bin/env bash
cd "\$(dirname "\$0")/.." && test -s main.$lang
EOF
fi

# syntax check, when the interpreter is here
case $lang in
  sh) bash -n "$main";;
  py) command -v python3 >/dev/null && python3 -c 'import sys; compile(open(sys.argv[1]).read(), sys.argv[1], "exec")' "$main";;
  js) command -v node >/dev/null && node --check "$main";;
  pl) command -v perl >/dev/null && perl -c "$main" 2>/dev/null;;
  rb) command -v ruby >/dev/null && ruby -c "$main" >/dev/null;;
  *) true;;
esac || echo "[!] could not verify syntax of $main"

echo "[+] created $target"
if (( ! yes )) && command -v scriptdeck >/dev/null; then
  printf 'Import into scriptdeck now? [y/N] '
  read -r a || a=''
  [[ $a == [yY]* ]] && scriptdeck import "$target"
fi
echo "[*] edit: $main"
