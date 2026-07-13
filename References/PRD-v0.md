# PRD v0 — Student Study Tool (Working Name: TBD)
**Owner:** Sateesh (Satz) | **Status:** DRAFT — Concept stage, pre-research
**Date:** 2026-07-07

> ⚠️ **HONESTY HEADER:** This is a v0 hypothesis document. Phase 1 field research is NOT done.
> Every section marked `[TBD-P1]` must be filled from real student research, not assumptions.
> Claude Code: do not treat TBD sections as validated. Do not let Sateesh build against them.

---

## 1. Problem (hypothesis)
Students preparing for exams/projects lose hours because their material is scattered
across books, web pages, screenshots, and handwritten notes. Existing tools (Keep,
Notion, WhatsApp self-chat) fail them at retrieval speed and offline reliability.

- Validated? **NO** — requires 4/5 unprompted pain signal in Phase 1 interviews.
- Kill condition: pain heard < 4/5 students → stop or re-frame.

## 2. Target user `[TBD-P1]`
- Hypothesis: students **grades 7–12 + college + competitive exam prep**, **global (English-speaking) ambition, India as beachhead and research market**, budget Android devices first
  — history: 8–12 → widened to 2–12 → **re-narrowed to 7–12+ same day (2026-07-07)** after Sateesh observed his own grade-2 child: primary kids get printed syllabus/question sheets, study is parent-driven — different product, different buyer (see Decision Log)
- ⚠️ Coach flag on "global": Phase 1 research reach is India (cousins, neighbours, Arjun's network).
  Interviews can only validate India. "Global" stays an unvalidated ambition until students
  in another market are actually researched — v1 claims must say "validated with Indian students".
- Global + under-13 users = children's privacy law (COPPA in US, GDPR-K in EU).
  Local-first / zero accounts / zero data collection is the compliance answer — this
  strengthens the local-first decision; log it as a strategic asset, not just a cost saving.
- Segments to research:
  - Grades 7–8: shared/parent device, first serious exams
  - Grades 9–12: board-exam pressure, near-universal home access (ASER 2024: ~89% of 14–16s) — likely core
  - College + competitive exam prep: own device more likely, self-driven — Sateesh's forced-pick primary = college
- ⚠️ Shared-device finding (Satz's own network, 2026-07-07): most school students he knows use a **parent's phone**, and at age 14 only ~27% own theirs. "Student's data lives on student's device" is at risk — Phase 1 device audit must record *whose* phone it is and *when* the student gets access.
- Primary persona: composite from real interviews — NOT YET CREATED
- Device profile: from device audit — NOT YET DONE

## 3. Product principles
1. **Local-first.** Works fully offline. Student's data lives on student's device.
2. **Retrieval speed is the product.** Find any note in <10 seconds.
3. **Layered growth.** Ship the spine, earn the right to add layers.
4. **Kids/students-first, money-second.** Free core forever; AI is the paid layer.
5. **English-only v1.** Languages later.

## 4. Roadmap (sequenced, gate-locked)
| Layer | Features | Infra cost | Gate to unlock |
|---|---|---|---|
| v1 Collect+Find | Scan/upload/link → project folders, highlight, tag, local FTS search | ₹0/mo | Phase 1–5 gates passed |
| v2 Shape | Outline view, chunk cards → study/presentation order | ₹0/mo | v1 used weekly by real students |
| v3 Remember | Exam reminders, spaced revisits | ₹0/mo | v2 retention proven |
| v4a AI free | On-device embeddings similarity (~90MB model) | ₹0/mo | v3 shipped |
| v4b AI paid | Cloud summaries, Q&A, weekly updates feed | ~₹15–25/user/mo | v4a shipped + pricing tested |

## 5. v1 scope (the spine)
**In:** camera scan + on-device OCR (ML Kit/Tesseract) · PDF/image upload · save links ·
project folders (by exam/project, not trails) · highlight text/area · manual tags · instant local search (FTS5, <300ms) ·
full offline operation · Android-first `[TBD-P1: confirm via device audit]` · auto-save every 30s ·
local-only backup/restore (JSON, no accounts)
**Out (explicitly):** trail/tree hierarchy · outline view · reminders · any AI · summaries · suggestions ·
updates feed · iOS · cloud sync · languages beyond English · mock tests · color/font extraction

## 6. Success metrics (draft — revise after Phase 1)
- Time-to-find any saved note: **< 10 sec**
- Exam-week return rate: **3+ unprompted opens**
- Save-to-retrieve ratio: student retrieves ≥ 30% of what they save
- OCR usable-accuracy on printed textbook pages: ≥ 90%

## 7. Non-goals
- Not a note-taking app (not competing with Notion on editing)
- Not a content platform (no feeds in free tier, none offline ever)
- Not a test-prep/question-bank app
- Not cloud-first; sync is a future convenience, never a requirement

## 8. Technical direction (v1)
- Platform: Android native or cross-platform `[decide after device audit]`
- OCR: on-device (ML Kit primary, Tesseract fallback)
- Storage: IndexedDB for media (screenshots, PDFs); SQLite/local DB for notes + FTS5 indexing
- Backup/restore: single JSON export containing all notes + media metadata; restore validates and merges (Wayfare 1.13 pattern)
- Auto-save: every 30 seconds (Wayfare 1.10 pattern) — no manual save burden
- Zero backend for v1. Zero accounts for v1 (local profile only).
- Constraint: must run acceptably on lowest-RAM device found in audit; 500+ notes searchable in <300ms

## 9. Business model
- Free: v1–v3 + on-device AI (v4a), forever
- Paid: cloud AI tier ~₹99/mo India (validate willingness in Phase 1: ask what they pay for now); regional pricing for other markets `[TBD — after India validation]`
- One-time launch costs: ~₹12,000 (Play ₹2,100 + Apple ₹8,300/yr if iOS + domain)

## 10. Risks & open questions
| Risk | Severity | Mitigation |
|---|---|---|
| Pain not real (Keep/WhatsApp good enough) | Fatal | Phase 1 gate; kill condition honored |
| OCR quality on Indian textbook prints | High | Prototype OCR in Phase 4 with real books |
| Students won't pay for AI tier | Medium | Free core stands alone; AI is upside |
| Solo-builder scope creep | High | CLAUDE.md contract + playbook gates |
| Low-RAM devices choke on local LLM | Medium | Embeddings-only free AI; RAM check for LLM |

## 11. Decisions log (see playbook for full log)
- Layered roadmap over big-bang launch — 2026-07-07
- Local-first architecture — 2026-07-07
- English-only v1 — 2026-07-07
- Embeddings-first AI strategy; updates feed never offline — 2026-07-07

## 12. Wayfare feature transfer (architecture patterns, not code)
Source: Wayfare PRD v2.0 — features reused for student context

| Wayfare feature | Student version | Layer | Why |
|---|---|---|---|
| Auto-save every 30s (1.10) | Auto-save captures without "save" button | v1 | Kids forget to save manually |
| Folders (1.11) | Project folders (Science exam / History project) | v1 | Organize by course/deadline, not research tree |
| FTS search 300ms (1.17) | "Find that diagram" search, <300ms response | v1 | **Core product** — retrieval speed IS the value |
| Screenshot + thumbnail (1.7) | Scan page → thumbnail for quick browsing | v1 | OCR'd textbook pages need visual context |
| Backup/restore JSON (1.13) | Device swap backup: all notes + metadata in one JSON | v1 | Local-first promise requires zero-server migration |
| Closed-tab persistence (1.18) | If scan app crashes, note stays | v1 | Reliability for exam week |
| Report generation (2.4) | "Generate study sheet" from project folder | v2 | Auto-chunks notes into presentation order |
| Replay/step-through (2.6) | "Review in order saved" study walkthrough | v2 | Test in Phase 3; only keep if students say "yes" |
| Grid view (3.1) | Browse all saved pages at once as cards | v2 | Maybe; test Phase 3 if time permits |

**NOT transferring:** Trail hierarchy (bloat) · BYOK API keys (students won't manage) · Color/font extraction (designer obsession) · Multi-browser support (Android first)

## 13. What this PRD is NOT yet
- Not validated (no research done)
- No wireframes, no IA, no visual direction (Phases 3–4)
- No final name, no brand
- v1.0 of this PRD is written ONLY after Phase 2 gate passes
