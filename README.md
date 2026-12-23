# One calculator in six languages

[![test](https://github.com/RdvnUmt/calculator-in-6-languages/actions/workflows/test.yml/badge.svg)](https://github.com/RdvnUmt/calculator-in-6-languages/actions/workflows/test.yml)

I wrote the same calculator in six languages to compare what parsing and evaluating an expression looks like in each one. Made for the BİL 395 course (2025).

| Language | Approach | Numbers | How to run |
|---|---|---|---|
| [C with Lex/Yacc](lex-yacc) | Grammar rules and precedence declarations | Decimals, supports powers | see below |
| [Ada](ada) | Recursion, splitting at the lowest-precedence operator | Integers | `gnatmake calculator.adb && ./calculator` |
| [Perl](perl) | Same approach | Integers | `perl calculator.pl` |
| [Prolog](prolog) | Logic rules over lists | Integers | `swipl calculator.pl` |
| [Rust](rust) | Same approach, with `Result` and an `enum` for errors | Decimals | `rustc calculator.rs && ./calculator` |
| [Scheme](scheme) | Same approach, with a functional loop | Integers | `guile -s calculator.scm` |

All of them support addition, subtraction, multiplication, division and parentheses, follow operator precedence, and report an error on division by zero. The integer versions drop the fractional part when dividing. Program messages are in Turkish.

To build the Lex/Yacc version:

```bash
cd lex-yacc
lex calculator.l
yacc -d calculator.y
gcc lex.yy.c y.tab.c -o calculator -lm
./calculator
```

## Example

```
-> (1 + 2) * (3 + 4)
= 21
-> 8 / 0
Hata: Sıfıra bölme hatası
```

The last line means "Error: division by zero".

## Tests

`test.sh` runs the same expressions through all six built versions and checks the results. It runs on GitHub Actions after every change.
