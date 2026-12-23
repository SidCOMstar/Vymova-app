#!/usr/bin/env bash
# Які видання збирати: друкує, наприклад, "de" або "uk usa de fr es it".
# Використання: editions.sh <базовий коміт>
# Якщо змінено лише файли одного видання — збираємо тільки його.
# Спільний код (або невідома база) — збираємо всі.
set -u
ALL="uk usa de fr es it"
base="${1:-}"
if [ -z "$base" ] || ! git cat-file -e "$base^{commit}" 2>/dev/null; then
  echo "$ALL"; exit 0
fi
need=""
add() { case " $need " in *" $1 "*) ;; *) need="$need $1";; esac; }
# Зміна лише рядка версії (pubspec.yaml, appVersion) не робить файл «спільною зміною».
only_version() {
  ! git diff -U0 "$base" HEAD -- "$1" | grep -E '^[+-]' | grep -vE '^(\+\+\+|---)' |
    grep -qvE '^[+-](version: |const appVersion = )'
}
while IFS= read -r f; do
  [ -z "$f" ] && continue
  case "$f" in
    lib/src/de/*|assets/audio_de/*|assets/asr_de/*|tools/de/*|android/app/src/de/*) add de ;;
    lib/src/fr/*|assets/audio_fr/*|assets/asr_fr/*|tools/fr/*|android/app/src/fr/*) add fr ;;
    test/es_*|lib/src/es/*|assets/audio_es/*|assets/asr_es/*|tools/es/*|android/app/src/es/*) add es ;;
    test/it_*|lib/src/it/*|assets/audio_it/*|assets/asr_it/*|tools/it/*|android/app/src/it/*) add it ;;
    lib/src/us_english.dart|assets/audio_us/*|tools/usa/*|android/app/src/usa/*) add usa ;;
    assets/audio/*|android/app/src/uk/*|tools/kokoro/*) add uk ;;
    tools/ci/*|*.md) ;;
    pubspec.yaml|lib/src/menu_screens.dart)
      if only_version "$f"; then :; else echo "$ALL"; exit 0; fi ;;
    *) echo "$ALL"; exit 0 ;;
  esac
done < <(git diff --name-only "$base" HEAD)
need="$(echo $need)"
echo "${need:-$ALL}"
