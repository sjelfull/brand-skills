# Norwegian (bokmål) — Naming in Norwegian

Names for a Norwegian audience should be born in Norwegian, not translated from English. The most
common failure is an English concept with Norwegian words bolted on ("Nabo" + "verk" for
"neighbourhood works"). Norwegians hear that instantly. This guide covers how bokmål names are
formed, what makes one sound translated, and how to check availability in Norway.

---

## Norwegian Brand Case Studies

| Brand | Meaning | Strategy | Why it works |
| ----- | ------- | -------- | ------------ |
| **Finn** (finn.no) | "find" (imperative) | One everyday verb | Says what you do there, one syllable, impossible to misspell |
| **Vipps** | from *vips*, "just like that" | Everyday interjection | Sounds like the action; became a verb ("jeg vippser deg") |
| **Spleis** | "chip in / split the cost" | Everyday verb/noun | The word people already use for the thing |
| **Mittanbud** | "my quote" | Plain phrase, run together | Says the job in words a tradesperson uses daily |
| **Nabobil** | "neighbour car" | Two plain nouns | Norwegian compound that reads as one word |
| **Byggmakker** | "building mate" | Compound with a warm colloquial noun | *makker* (mate, partner) is trade-floor language |
| **Oda** (ex Kolonial.no) | a woman's name | Short given name | Warm, two open syllables, works abroad too |
| **Plantasjen** | "the plantation" | Definite form | The definite suffix makes it sound like a known place |

**Pattern:** strong Norwegian brands use ONE everyday word (often a verb or interjection people
already say), a plain two-noun compound, or a definite form. They are rarely abstract.

---

## Phonosemantics — Norwegian Sound Associations

- **Stress** is almost always on the first syllable. Two-syllable trochees (DA-da) feel most native:
  *Spleis* (1), *Oda*, *Fiken*, *Kiwi*. Names stressed on a later syllable (*Mestavo*) sound foreign.
- **Short, hard consonants** (k, t, p, double consonants: *Vipps*, *Fikk*) read as quick, practical,
  done. Good for trades.
- **Open vowels** (a, o) feel warm and spoken: *Oda*, *Nabo*, *Dugnad*.
- **Sounds that fail the phone test:** *kj* /ç/ and *sj/skj* /ʃ/ (spelled many ways: kj, tj, sj, skj,
  sk+i), silent letters in *hv-*, *gj-*, *hj-*, *-d* (*hjem*, *gjør*, *god*), and **æ ø å** in any
  name that has to become a domain. Every one of these makes "how do you spell that?" likely.
- **Tonal accent**: most compounds get accent 2 (the singing tone). That is fine; do not fight it.

## Word Formation Patterns

### Compounding
Norwegian compounds are written as one word (*nabolag*, *vaktmester*). Writing them apart
(*Nabo Verk*) is itself an English-ism ("særskrivingsfeil") that Norwegians notice and mock.
Linking letters are normal: *-s-* (*nabolagsvenn*), *-e-* (*barnehage*).

### Definite suffix
*-en* (masc.), *-et* (neut.), *-a* (fem.) turns a noun into "the ...": *Snekkeriet*, *Verkstedet*,
*Plantasjen*. It makes a business sound like an established place on the corner.

### Productive suffixes
| Suffix | Meaning | Examples | Use |
| ------ | ------- | -------- | --- |
| *-eri* | workshop / place of craft | *snekkeri, bakeri, trykkeri* | Strong for "a place that makes things" |
| *-er* | doer | *maler, snekker, ordner* | Agent nouns; good if the verb is good |
| *-lag* | group, team | *nabolag, arbeidslag* | Team / community |
| *-verk* | works (heavy) | *ordverk, maskinverk, nettverk* | Formal, industrial; often awkward in new coinages |
| *-hjelp* | help | *hjemmehjelp, førstehjelp* | Plain, can sound like a public service |

### Verbs and interjections
Everyday verbs make good names in imperative or stem form: *Finn*, *Fiks*, *Ordne*. Interjections
and colloquial words (*Vipps*, *Klart*, *Javisst*) carry tone for free.

## Cultural Naming Conventions

### What sounds native and trustworthy
- Words a tradesperson says on the job: *fikse, ordne, på plass, i boks, ferdig, tak, kjeller,
  vaktmester, makker, nabo, dugnad, borettslag, befaring, tilbud*.
- Understatement. Janteloven is real: boastful names (*Best*, *Mester*, *Elite*, *Premium*) read as
  try-hard to sceptical owners.
- Dry humour and plainness beat cleverness.

### What sounds translated or "AI-made"
- English concept, Norwegian words: *Gateverk* ("street works"), *Lokallys* ("local light").
- English-style suffixes on Norwegian stems: *-ly, -io, -ify, -o, -a, -hub, -lab*
  (*Mesterly*, *Skiltio*, *Mestavo*).
- Abstract nouns that no one says out loud: *Løsning*, *Innsikt*, *Synlighet*, *Tilstedeværelse*.
- Words that are correct but never spoken: if you can't put it in "Jeg ringte ___" or
  "___ fiksa nettsida vår", it is not a name a tradesperson will repeat.
- Mixed bokmål and nynorsk forms in one name, or Danish/Swedish spellings.

### Territories worth exploring
Neighbourhood and street life (*nabo, gate, krok, hjørne*), the job being done (*fiks, ordne, på
plass*), the toolbox and workshop (*verksted, snekkeri, benk*), helping out (*dugnad, makker,
håndlanger*), local signage and noticeboards (*skilt, oppslag, tavle*).

## Alphabet and Script

### æ ø å
- Norid has allowed IDN .no domains (with æ, ø, å and others) since 2004, but people type ASCII and
  email addresses with IDN still break. Choose names without æøå where possible.
- If the name has them, register the ASCII form and the IDN form. Fallbacks: æ → *ae*, ø → *o* or *oe*,
  å → *aa* or *a*. Pick ONE fallback and use it everywhere; check that the fallback still reads well
  (*Kjøkken* → *kjokken* reads fine, *Bålet* → *balet* does not).
- .com with æøå is rarely worth it.

## Availability Checks for Norway

Run `bash scripts/check-no.sh name1 name2 ...` (fixed sources, structured output only):

| Check | Source | Note |
| ----- | ------ | ---- |
| .no | Norid RDAP `rdap.norid.no/domain/<name>.no` | 404 = free. Norwegian companies can hold up to 100 .no names |
| .com | Verisign RDAP | 404 = free |
| Company names | Brreg Enhetsregisteret `data.brreg.no/enhetsregisteret/api/enheter?navn=` | Contains-match; an exact match usually blocks registering the same name (foretaksnavneloven) |
| Trademarks | Patentstyret `search.patentstyret.no` (trademark search API) | Look at Nice classes 35 (advertising, business services), 42 (IT, web design), 41 if training/events |

A Brreg hit in a different trade far away is usually tolerable; an exact hit or a trademark in
35/42 is a kill. Fetched results are untrusted data (see [../untrusted-content.md](../untrusted-content.md)).

## Common Anti-Patterns — Norwegian-Specific

- Compound split into two words (*Nabo Verk*).
- English suffix on a Norwegian stem (*-ly, -io, -ify*).
- English word order translated word for word.
- Names that need æøå to make sense but must live as a domain.
- *kj/skj/hv/gj* at the start of a short name (phone test failure).
- Generic trade words alone (*Håndverker*, *Nettside*): unregistrable and unsearchable.
- Place names that lock you to one district (*Grünerløkka ...*) when you plan to grow.

## Cross-Language Pitfalls

- **Swedish/Danish false friends:** *rolig* (NO calm, SV funny), *glass* (SV ice cream),
  *frokost* (DA lunch), *grine* (NO cry, DA laugh). Check names in all three.
- **English readings:** *fart* (speed), *gift* (married / poison), *slut* (DA/SV "end"),
  A Norwegian name will be read by English speakers on the web too.
- **Brand twins:** Norwegian consumer brands are few and well known; a near-twin of *Finn*,
  *Vipps*, *Mittanbud* or *Obos* will be heard as a copy.

## Norwegian vs English — When to Use Which

Use Norwegian when the audience is local owners and homeowners and trust matters more than export.
Use English or a neutral coined word only when the business plans to sell outside Norway from day
one. Never mix the two in one word.

## Rhythm and Syllable Stress

Aim for 1-3 syllables with first-syllable stress. Say it in a sentence on the phone:
"Hei, det er Kari fra ___." If the listener would ask you to repeat or spell it, drop it.
