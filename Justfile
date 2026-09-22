root := justfile_directory()

export TYPST_ROOT := root
export FONTS_DIR := root / "assets" / "fonts"
export COMPILE_COMMAND_BASE := "typst compile"
export WATCH_COMMAND_BASE := "typst watch"

# The languages `all` expands to.
LANGUAGES := "fr en"

[private]
default:
    @just --list --unsorted

# compile the memoir into main-<lang>.pdf. lang: fr, en or all
compile lang="all":
    #!/usr/bin/env bash
    set -euo pipefail

    case "{{ lang }}" in
        fr | en) targets=("{{ lang }}") ;;
        all) targets=({{ LANGUAGES }}) ;;
        *) echo "unknown language '{{ lang }}': expected fr, en or all" >&2 ; exit 1 ;;
    esac

    for target in "${targets[@]}"; do
        echo "compiling $target into main-$target.pdf"
        {{ COMPILE_COMMAND_BASE }} main.typ "main-$target.pdf" --input lang="$target" --font-path "$FONTS_DIR"
    done

# recompile the memoir on every change. lang: fr, en or all
watch lang="fr":
    #!/usr/bin/env bash
    set -euo pipefail

    case "{{ lang }}" in
        fr | en) targets=("{{ lang }}") ;;
        all) targets=({{ LANGUAGES }}) ;;
        *) echo "unknown language '{{ lang }}': expected fr, en or all" >&2 ; exit 1 ;;
    esac

    # One language: hand the terminal straight to typst, so Ctrl-C reaches it.
    if [ "${#targets[@]}" -eq 1 ]; then
        echo "watching {{ lang }} into main-{{ lang }}.pdf"
        exec {{ WATCH_COMMAND_BASE }} main.typ "main-{{ lang }}.pdf" --input lang="{{ lang }}" --font-path "$FONTS_DIR"
    fi

    # Several languages: one watcher each, all stopped together. The `+` expansion keeps
    # `set -u` happy if the trap fires before any watcher started.
    pids=()
    trap 'kill ${pids[@]+"${pids[@]}"} 2> /dev/null' EXIT INT TERM

    for target in "${targets[@]}"; do
        echo "watching $target into main-$target.pdf"
        {{ WATCH_COMMAND_BASE }} main.typ "main-$target.pdf" --input lang="$target" --font-path "$FONTS_DIR" &
        pids+=($!)
    done

    wait
