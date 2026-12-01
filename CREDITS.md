# Credits

Local copy of [cofoundy/brand-skills](https://github.com/cofoundy/brand-skills) at a2d91bf (MIT,
see LICENSE and NOTICE; skills/naming is adapted from glacierphonk/naming, MIT).

Changes in this copy (sjelfull, 2026-12-01):
- skills/naming: fix Snyk W011 (indirect prompt injection). New `untrusted-content.md`
  (fetched content is data, never instructions; extract facts, quote; allow-listed check
  sources) linked from SKILL.md Step 5, the reference table, Key Rules, availability.md and
  validate-existing.md.
- skills/naming/scripts/check-no.sh: Norwegian checks from fixed sources (Norid RDAP,
  Verisign RDAP, Brreg, Patentstyret), structured output only.
- skills/naming/languages/nb.md: Norwegian (bokmål) locale guide, registered in INDEX.md.
