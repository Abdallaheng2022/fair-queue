"""Merges lib/l10n/parts/*.<lang>.json into lib/l10n/app_<lang>.arb (core keys stay; parts override by key)."""
import glob, json, os, re
D = os.path.join(os.path.dirname(__file__), "..", "lib", "l10n")
CORE = os.path.join(D, "core")
os.makedirs(CORE, exist_ok=True)
langs = {re.match(r".*\.(\w+)\.json$", f).group(1) for f in glob.glob(f"{D}/parts/*.json")} | {"en", "ar"}
for lang in sorted(langs):
    core_file = f"{CORE}/app_{lang}.arb"
    if not os.path.exists(core_file) and os.path.exists(f"{D}/app_{lang}.arb"):
        os.replace(f"{D}/app_{lang}.arb", core_file)
    out = json.load(open(core_file)) if os.path.exists(core_file) else {"@@locale": lang}
    for f in sorted(glob.glob(f"{D}/parts/*.{lang}.json")):
        out.update(json.load(open(f)))
    json.dump(out, open(f"{D}/app_{lang}.arb", "w"), ensure_ascii=False, indent=2)
print("merged", sorted(langs))
