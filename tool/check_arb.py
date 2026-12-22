"""Checks a translation part (lib/l10n/parts/full.<lang>.json) has every English key and the same {placeholders}."""
import json, re, sys, os
D = os.path.join(os.path.dirname(__file__), "..", "lib", "l10n")
raw = json.load(open(f"{D}/app_en.arb"))
en = {k: v for k, v in raw.items() if not k.startswith("@")}
names = {k: sorted(raw.get("@" + k, {}).get("placeholders", {})) for k in en}
bad = 0
for lang in sys.argv[1:]:
    tr = json.load(open(f"{D}/parts/full.{lang}.json"))
    for k, v in en.items():
        if k not in tr: print(lang, "missing", k); bad += 1
        elif [n for n in names[k] if "{" + n not in tr[k]] or tr[k].count("{") != tr[k].count("}"):
            print(lang, "placeholder or brace problem", k, names[k]); bad += 1
    for k in tr:
        if k not in en: print(lang, "extra", k); bad += 1
print("OK" if not bad else f"{bad} problems")
sys.exit(1 if bad else 0)
