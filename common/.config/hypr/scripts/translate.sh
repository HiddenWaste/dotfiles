#!/usr/bin/env bash
# translate.sh — quick es <-> en translate popup for the tui-applet setup
#
# Deps: translate-shell (pacman -S translate-shell), wl-clipboard
#
# Usage:
#   translate.sh          interactive prompt
#   translate.sh --clip   translate whatever is on the clipboard first, then prompt
#   translate.sh --sel    same, but uses the primary selection (just highlight text, no copy needed)
#
# In the prompt:
#   hola, ¿qué tal?      auto-detects direction (es -> en, en -> es)
#   >es the cat          force English -> Spanish
#   >en el gato          force Spanish -> English
#   ?correr              full dictionary view (definitions, alternatives, examples)
#   q / Ctrl-D           quit (closes the popup)
#
# The last translation is always copied to your clipboard.

HIST="${XDG_CACHE_HOME:-$HOME/.cache}/tui-translate_history"
mkdir -p "$(dirname "$HIST")" && touch "$HIST"
history -r "$HIST"

dim=$'\e[2m'; bold=$'\e[1m'; yel=$'\e[33m'; grn=$'\e[32m'; rst=$'\e[0m'
# \001 \002 wrap escape codes so readline measures the prompt correctly
PROMPT=$'\001\e[36m\002 ❯ \001\e[0m\002'

norm() { local s="${1,,}"; s="${s//[[:punct:]¿¡]/}"; echo "${s//[[:space:]]/}"; }

translate() {
    local text="$1" out dir full=0

    if [[ "$text" == \?* ]]; then full=1; text="${text#\?}"; fi

    case "$text" in
        ">es "*) text="${text#>es }"; dir="en → es"; src="en"; tgt="es" ;;
        ">en "*) text="${text#>en }"; dir="es → en"; src="es"; tgt="en" ;;
        *)
            # Try translating to English; if nothing changed, it was already English.
            out=$(trans -b :en "$text" 2>/dev/null)
            if [[ "$(norm "$out")" == "$(norm "$text")" ]]; then
                dir="en → es"; src="en"; tgt="es"; out=""
            else
                dir="es → en"; src="es"; tgt="en"
            fi
            ;;
    esac

    if (( full )); then
        echo
        trans "$src:$tgt" "$text" 2>/dev/null
        out=$(trans -b "$src:$tgt" "$text" 2>/dev/null)
    else
        [[ -z "$out" ]] && out=$(trans -b "$src:$tgt" "$text" 2>/dev/null)
        echo
        echo "  ${dim}${dir}${rst}"
        echo "  ${bold}${grn}${out}${rst}"
    fi

    if [[ -z "$out" ]]; then
        echo "  ${yel}no result (offline?)${rst}"
    else
        printf '%s' "$out" | wl-copy 2>/dev/null
    fi
    echo
}

clear
echo "  ${bold}traductor${rst}  ${dim}auto · >es · >en · ?palabra · q${rst}"
echo

case "$1" in
    --clip) init=$(wl-paste -n 2>/dev/null) ;;
    --sel)  init=$(wl-paste -p -n 2>/dev/null) ;;
esac
if [[ -n "${init// }" ]]; then
    echo "${dim} ❯ ${init}${rst}"
    translate "$init"
fi

while IFS= read -e -r -p "$PROMPT" line; do
    [[ -z "${line// }" ]] && continue
    [[ "$line" == "q" || "$line" == ":q" ]] && break
    history -s "$line"
    printf '%s\n' "$line" >> "$HIST"
    translate "$line"
done
