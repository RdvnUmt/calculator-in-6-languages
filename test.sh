#!/usr/bin/env bash
# Aynı işlemleri altı hesap makinesine verir, çıktıları karşılaştırır.
cd "$(dirname "$0")" || exit 1
fail=0
check() { # ad, komut, işlem, beklenen
  out=$(printf '%s\nexit\n' "$3" | timeout 20 bash -c "$2" 2>&1)
  if grep -qF -- "$4" <<<"$out"; then echo "ok    $1  $3 -> $4"
  else echo "HATA  $1  $3 (beklenen: $4)"; echo "$out" | tail -4; fail=1; fi
}
run() { # ad, komut, sonuç öneki
  check "$1" "$2" "3 + 5" "$3 8"
  check "$1" "$2" "(1 + 2) * 4" "$3 12"
  check "$1" "$2" "2 + 3 * 4" "$3 14"
  check "$1" "$2" "10 - 2 - 3" "$3 5"
  check "$1" "$2" "(1 + 2) * (3 + 4)" "$3 21"
  check "$1" "$2" "100 / 10 / 5" "$3 2"
  check "$1" "$2" "8 / 0" "ıfıra"
}
check lex-yacc lex-yacc/calculator "3.5 + 2.5" ": 6"
check lex-yacc lex-yacc/calculator "2^3^2" ": 512"
check lex-yacc lex-yacc/calculator "10 - 2 - 3" ": 5"
check lex-yacc lex-yacc/calculator "8 / 0" "Sifira bolme"
run perl   "perl perl/calculator.pl" "="
run rust   rust/calculator "="
run ada    "ada/calculator | tr -s ' '" "="
run prolog "swipl prolog/calculator.pl" "="
run scheme "guile --no-auto-compile -s scheme/calculator.scm" "="
exit $fail
