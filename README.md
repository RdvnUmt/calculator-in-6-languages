# Altı dilde hesap makinesi

[![test](https://github.com/RdvnUmt/calculator-in-6-languages/actions/workflows/test.yml/badge.svg)](https://github.com/RdvnUmt/calculator-in-6-languages/actions/workflows/test.yml)

Aynı hesap makinesini altı farklı dilde yazdım. Amaç, bir ifadeyi ayrıştırıp hesaplamanın her dilde nasıl göründüğünü karşılaştırmaktı. BİL 395 dersi için yapıldı (2025).

| Dil | Yöntem | Sayılar | Çalıştırma |
|---|---|---|---|
| [C, Lex/Yacc](lex-yacc) | Dilbilgisi kuralları ve öncelik tanımları | Ondalıklı, üs alma var | aşağıda |
| [Ada](ada) | En düşük öncelikli işlemden bölerek özyineleme | Tam sayı | `gnatmake calculator.adb && ./calculator` |
| [Perl](perl) | Aynı yöntem | Tam sayı | `perl calculator.pl` |
| [Prolog](prolog) | Listeler üzerinde mantıksal kurallar | Tam sayı | `swipl calculator.pl` |
| [Rust](rust) | Aynı yöntem, hata için `Result` ve `enum` | Ondalıklı | `rustc calculator.rs && ./calculator` |
| [Scheme](scheme) | Aynı yöntem, işlevsel döngü | Tam sayı | `guile -s calculator.scm` |

Hepsi toplama, çıkarma, çarpma, bölme ve parantezi destekler, işlem önceliğine uyar ve sıfıra bölmede hata verir. Tam sayılı sürümlerde bölmenin kesirli kısmı atılır.

Lex/Yacc sürümü:

```bash
cd lex-yacc
lex calculator.l
yacc -d calculator.y
gcc lex.yy.c y.tab.c -o calculator -lm
./calculator
```

## Örnek

```
-> (1 + 2) * (3 + 4)
= 21
-> 8 / 0
Hata: Sıfıra bölme hatası
```

## Test

`test.sh` aynı işlemleri derlenmiş altı sürüme verip sonuçları denetler. Her değişiklikte GitHub Actions'ta çalışır.
