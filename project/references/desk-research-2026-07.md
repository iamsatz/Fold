# Desk Research — Competitive Landscape & Market Signals
**Date:** 2026-07-07 | **Author:** AI coach (secondary/desk research only)

> ⚠️ **What this is NOT:** This does not validate the pain hypothesis, and it does not
> replace the Phase 1.5 competitive teardown — Satz must still test each product
> hands-on with a real study task. Desk research informs; field research validates.
> The Phase 1 gate (4/5 unprompted pain) is unchanged.

---

## 1. Competitor gaps found (documented, secondary sources)

| Product | Documented weakness for the student use case |
|---|---|
| **Google Keep** | No folders — only labels, hard-capped at 50. OCR search works on clean images but degrades on complex layout/poor print. Cloud-dependent. Not study-structured. |
| **Notion** | Offline mode exists (since ~Aug 2025) but is manual per-page, per-device; sub-pages not auto-included; mobile syncs only on Wi-Fi; media can't be attached offline. Heavy for budget Androids; complex for school kids. |
| **Evernote** | Free tier gutted (Nov 2025): **50 notes, 1 notebook, 2 devices**. Effectively no longer a free option for students. |
| **OneNote** | Strong OCR + free, but sync-first, heavyweight, desktop-centric mental model; organization burden on the user. |
| **Scanner apps** (CamScanner, Adobe Scan, Microsooft Lens, FairScan) | Scan well but stop at PDF creation — no study-oriented organization, tagging, or fast retrieval. Output goes to gallery/drive and gets lost again. |
| **WhatsApp self-chat / gallery screenshots** | Zero structure, zero OCR search (gallery search is device-dependent), the "scattering" itself. |
| **Big edtech** (Physics Wallah, Testbook, Doubtnut, DIKSHA) | Content-delivery platforms — they push material *at* students. None organizes the student's *own* scattered material. Different job entirely. |

**Desk-level conclusion:** there is a plausible open gap for an *offline-first personal
study-material organizer with fast OCR search* on budget Android. No direct competitor
found doing exactly this. Plausible ≠ validated — students may not feel the pain enough
to adopt anything (Keep + gallery may be "good enough"). Only Phase 1 answers that.

## 2. Device-access data (for the grades 2–12 decision)

- ASER 2024: ~89% of rural 14–16-year-olds have a smartphone **at home**; ~90% can use one.
- But **ownership** is much lower: ~27% of 14-year-olds own their phone (~38% at 16).
- Younger children (grades 2–5) almost always use a **parent's** device, supervised.
- Economic Survey 2025-26: most teen smartphone use is social media, not study (~57% used it for education in the survey week vs ~76% for social media).

**Implication:** grades 2–5 = parent's device + parent as buyer + supervised time.
That is a structurally different product. Segments must be researched separately.

## 3. Risks this raises for Fold

1. **Shared-device reality:** if most school users are on a parent's phone, "student's data lives on student's device" needs rethink (profiles? whose phone?). Add to Phase 1 device audit: *whose phone is it, and when do you get it?*
2. **Attention competition:** the phone is primarily a social device for teens; a study tool fights distraction context. Observe this in Phase 1 (where does study time actually happen — phone, book, laptop?).
3. **OCR on handwriting:** consumer OCR is reliable on print, weak on handwritten notes. v1 scope says printed-page OCR ≥90% — keep handwriting explicitly out or flagged experimental.
4. **"Good enough" incumbents:** Keep is free, preinstalled-adjacent, and has passable OCR search. The kill condition exists for exactly this reason.

## 4. Sources

- ASER via [National Herald](https://www.nationalheraldindia.com/national/only-57-percent-of-rural-indian-children-use-phones-to-study-aser-report) and [The Federal](https://thefederal.com/category/education/schools/9-in-10-indian-teens-have-a-smartphone-not-even-6-in-10-use-it-to-learn-242233)
- Phone ownership by age: [SellCell](https://www.sellcell.com/blog/how-many-kids-have-a-mobile-phone/)
- Teen usage: [Business Today — Economic Survey 2025-26](https://www.businesstoday.in/union-budget/story/economic-survey-2025-26-89-rural-teens-use-smartphones-not-to-study-but-for-social-media-513441-2026-01-29)
- Notion offline limits: [Notion help](https://www.notion.com/help/guides/working-offline-in-notion-everything-you-need-to-know), [Notion Backups](https://notionbackups.com/guides/notion-offline-mode), [9to5Mac](https://9to5mac.com/2025/08/20/notion-offline-mode/)
- Keep label cap / no folders: [Google support thread](https://support.google.com/docs/thread/8642562), [Keep help](https://support.google.com/keep/answer/6191044)
- Keep OCR quality: [Cisdem](https://www.cisdem.com/resource/google-keep-ocr.html)
- Evernote free-tier cuts: [Evernote blog](https://evernote.com/blog/evernote-free-note-limits), [Evernote help](https://help.evernote.com/hc/en-us/articles/23565231682323)
- Scanner alternatives: [AlternativeTo](https://alternativeto.net/software/camscanner/)
- Edtech landscape: [Skoodos Bridge](https://skoodosbridge.com/blog/top-edtech-platforms-exam-preparation-2025), [Built In](https://builtin.com/articles/top-edtech-companies-in-india)
