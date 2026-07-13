# Student Study Tool — Research & Design Playbook
**Project codename:** TBD | **Owner:** Satz | **Started:** July 2026
**Working problem statement (draft):** Students preparing for exams/projects lose hours because their material is scattered across books, web, and notes.

---

## How to Use This Doc
- Work top to bottom. Do not skip gates.
- Every phase has: Goal → Activities → Deliverables → Checklist Gate.
- A gate not passed = do not move forward. This is the discipline.
- Log every decision in the Decision Log (bottom). This becomes your case study.

---

# PHASE 0 — Setup (2–3 days)

**Goal:** Create the container for everything so the case study writes itself forward.

### Activities
1. Create one project folder (Notion / Obsidian / local folder):
   - `/research` — raw notes, photos, recordings
   - `/decisions` — decision log
   - `/sketches` — photographed paper sketches
   - `/tests` — usability test notes and recordings
   - `/references` — competitor screenshots, articles
2. Write your **AI boundary rule** (one paragraph): what AI is allowed to do (build, code) vs. what YOU do (research, decisions, sketches, design calls). Sign it. Date it.
3. Define success metrics for v1 (draft, revise after research):
   - "A student can find any saved note in under 10 seconds"
   - "A student returns to the app 3+ times in exam week without a reminder"

### Checklist Gate
- [x] Folder structure exists
- [x] AI boundary rule written and dated
- [x] Draft success metrics written
- [x] Decision log started (even if empty)

---

# PHASE 1 — Discover / Field Research (Weeks 1–2)

**Goal:** Find out if the pain is real, how big it is, and what students actually do today. NOT to validate your idea — to observe reality.

### 1.1 Recruit 5–8 students
- Mix: 2–3 school (grades 7–12 — at least one from 7–8, one from 9–12), 2–3 college, 1–2 competitive exam prep
- Satz's confirmed pool (2026-07-07): 8th class, 10th class, BCom, engineering students — need 1 more, ideally 11th/12th or competitive exam prep (NEET/JEE/govt)
- Device audit addition: record WHOSE phone each student uses (own vs parent's) and when they get access — most in Satz's network use a parent's phone
- Sources: cousins, neighbours, Ishanvi's seniors, Arjun's network, apartment community
- Incentive: ₹200 recharge or snacks — small, respectful

### 1.2 Observation sessions (60 min each)
Watch them prepare for a real exam or project. Rules:
- **Do NOT pitch your idea.** Not even a hint.
- Sit beside, not across. Say "pretend I'm not here."
- Note WHERE TIME DIES: searching, re-reading, switching apps, asking friends.
- Photograph their setup (with permission): desk, phone screen, notebook.

### 1.3 Interview script (30 min, after observation)
Warm-up:
- "Tell me about your last big exam or project."
- "Walk me through how you prepared, day by day."

Digging (the gold):
- "Show me your phone — where do study screenshots live?"
- "When you needed that ONE diagram/note the night before, what happened?"
- "What did you do at 11pm the night before? Show me."
- "Have you ever lost or couldn't find something you saved? What happened?"
- "What apps did you try for studying? Why did you stop using them?"

Closing:
- "If you had a magic wand for exam prep, what disappears?"
- Never ask: "Would you use an app that…" (leading, worthless answer)

### 1.4 Interview rules (coach notes)
| Do | Don't |
|---|---|
| Ask "show me" | Ask "would you" |
| Follow silences — wait 5 sec | Fill silences with your words |
| Ask "why?" 3 levels deep | Accept first answer |
| Record (with permission) | Trust memory |
| Note exact quotes | Paraphrase in your notes |

### 1.5 Competitive teardown
Test each for one real study task (save 5 things, find 1 later):
| Product | Strength | Where students abandon it | Offline? | Price |
|---|---|---|---|---|
| Google Keep | | | | |
| Notion | | | | |
| WhatsApp self-chat | | | | |
| Physical notebook | | | | |
| Phone screenshots/gallery | | | | |
| Zotero | | | | |
| Samsung Notes / Apple Notes | | | | |

Fill this yourself. Screenshots into `/references`.

### 1.6 Device audit
For every student interviewed, record:
- Phone: model, RAM, storage free, Android/iOS version
- Laptop: yes/no, RAM, age
- Internet: wifi at home? data limits?

This decides your local-LLM feasibility and Android-vs-iOS call with DATA, not guesses.

### Checklist Gate — Phase 1
- [ ] 5+ observation sessions done
- [ ] All interviews recorded/noted with exact quotes
- [ ] Competitive teardown table filled
- [ ] Device audit table filled
- [ ] Raw notes in `/research`
- [ ] The scattered-material pain heard unprompted from 4/5 students
- **If pain < 4/5 → STOP. Re-examine or kill. This gate protects your months.**

---

# PHASE 2 — Define (Week 3)

**Goal:** Turn raw research into ONE sharp problem.

### Activities
1. **Affinity mapping:** every observation/quote on a sticky (physical or FigJam). Cluster. Name clusters. No AI — your eyes, your synthesis.
2. **Top 3 pains** ranked by: frequency × intensity × your ability to solve.
3. **Pick ONE.** Write the problem statement:
   > "[Student type] struggles to [job] when [situation], because [root cause], which makes them feel [emotion]."
4. **Jobs To Be Done** (3–5 max):
   > "When I [situation], I want to [motivation], so I can [outcome]."
5. **HMW statements** (How Might We) — 5–8, from the JTBDs.
6. Revise success metrics from Phase 0 with real numbers from research.
7. **Persona-lite:** 1 primary persona from real interviewees (name, device, context, quote). Not fictional demographics — composite of real people you met.

### Checklist Gate — Phase 2
- [ ] Affinity map photographed and saved
- [ ] One problem statement, one sentence, no "and"
- [ ] 3–5 JTBDs written
- [ ] 5–8 HMWs written
- [ ] Success metrics updated with research numbers
- [ ] You can say the problem out loud in 10 seconds without notes

---

# PHASE 3 — Ideate (Week 4)

**Goal:** Diverge widely, then converge honestly.

### Activities
1. **Crazy 8s:** 8 sketches in 8 minutes, per HMW. Paper only. Ugly is good.
2. **3 concept directions** (not variations — genuinely different):
   - e.g., A: search-first tool / B: project-box workspace / C: exam-countdown companion
   - **GUARD:** Do NOT sketch a tree/trail hierarchy UI — that's designer-research DNA (Wayfare). Instead ask students: "Here's your 20 saved notes for exam week — how do you want to review them?" Watch what they request. Their needs, not your assumptions.
3. **Concept test:** show sketches (paper photos fine) to 3 students from Phase 1. "What do you think this does?" — comprehension test, not preference test.
4. **Converge:** pick one direction. Log WHY in Decision Log — this paragraph is case-study gold.

### Checklist Gate — Phase 3
- [ ] 20+ sketches exist, photographed
- [ ] 3 distinct concepts articulated
- [ ] 3 students saw concepts; their words recorded
- [ ] One direction chosen with written rationale

---

# PHASE 4 — Prototype (Weeks 5–6)

**Goal:** Make it testable at the cheapest fidelity that answers the riskiest question.

### Fidelity ladder (climb only as needed)
1. **Paper prototype** — flows, IA. Test: can a student navigate?
2. **Figma clickable** — grayscale first. Test: comprehension, flow, labels.
3. **Visual design pass** — type system, color, components. Only after grayscale flow passes testing.
4. **Coded prototype** — only for testing OCR/scan feel (paper can't fake camera UX).

### Craft standards (award-bar, from day one)
- Type: 6-tier system (you already have this pattern from portfolio work)
- Color: WCAG AA minimum, check APCA too (you have FreeStyle for this)
- Touch targets: 48dp min (Material), 44pt (HIG)
- Motion: purposeful only — define 2–3 motion principles, no decoration
- Empty states, error states, offline states designed BEFORE happy path polish
- One-hand reachability on phones — thumb-zone map every key screen

### Checklist Gate — Phase 4
- [ ] Riskiest assumption identified and prototyped first
- [ ] Grayscale flow complete before any visual polish
- [ ] All states designed (empty/error/offline/loading)
- [ ] Accessibility pass done (contrast, targets, labels)

---

# PHASE 5 — Test (Week 7)

**Goal:** Watch 5 students use the prototype. Find where it breaks.

### Protocol
1. Task-based, not tour-based: "You saved notes for Science exam last week. Find the diagram about photosynthesis." Then watch.
2. Think-aloud: "Say what you're thinking as you go."
3. You say NOTHING when they struggle. Struggling = data.
4. 5 users finds ~85% of usability problems (Nielsen). Don't over-recruit.
5. Severity-rank findings: blocker / major / minor.
6. Fix blockers → retest 2–3 users → then move on.

### Checklist Gate — Phase 5
- [ ] 5 task-based tests recorded
- [ ] Findings ranked by severity
- [ ] Blockers fixed and re-tested
- [ ] Success metric measured (e.g., time-to-find < 10 sec: pass/fail)

---

# PHASE 6 — Ship v1 (Weeks 8–12)

**Goal:** Smallest lovable spine: Collect + Find. Nothing else.

### Scope guard (print this)
| In v1 | NOT in v1 |
|---|---|
| Scan/upload/link into project folders | Outline view (v2) |
| Highlight + tag | Reminders (v3) |
| Instant local search (FTS) | Any AI (v4) |
| English only | Telugu/other languages |
| Android first (pending device audit) | iOS (pending device audit) |
| Offline-first, on-device OCR | Cloud sync |

### Build checklist
- [ ] On-device OCR working (ML Kit / Tesseract)
- [ ] SQLite FTS5 search under 1 sec on 500 notes
- [ ] Works fully in airplane mode
- [ ] Tested on lowest-RAM device from your audit
- [ ] Play Store listing: screenshots, copy, privacy policy
- [ ] Analytics: local-respecting, minimal (opens, saves, searches, time-to-find)

---

# ONGOING TRACKS (run parallel to all phases)

## A. Documentation / Case Study (daily, 10 min)
- Decision Log entry format: `Date | Decision | Options considered | Why | What would change my mind`
- Photograph everything: sketches, sticky walls, test sessions
- Weekly one-paragraph journal: what I learned this week
- Case study skeleton (fill as you go, never at the end):
  1. Context & problem
  2. Research (what I did, what surprised me)
  3. Definition (the one problem, and what I said no to)
  4. Exploration (directions considered, why one won)
  5. Craft (system decisions: type, color, motion, states)
  6. Testing (what broke, what I fixed)
  7. Outcome (metrics, learnings, what's next)

## B. Design Education (I coach per phase)
| When you reach | I teach |
|---|---|
| Phase 1 | Non-leading question craft, observation note-taking |
| Phase 2 | Synthesis, affinity mapping, JTBD framing |
| Phase 3 | Divergent thinking, concept vs. variation |
| Phase 4 | Fidelity strategy, systems craft, motion principles |
| Phase 5 | Usability protocol, severity ranking |
| Phase 6 | Ruthless prioritization, launch craft |

Rule: you do the exercise FIRST, then bring it to me for critique. I never do it for you — that's the "pro without AI dependency" deal.

## C. Award-bar quality track (honest framing)
- Material Design Awards / Google Play Best of = 2–3 year bar: exceptional craft + accessibility + traction
- Realistic v1 targets: Play Store "Made in India" visibility, education category feature
- What awards actually reward: coherent system, accessibility excellence, meaningful innovation (your local-first angle IS the story), polish in states and motion
- Every phase gate above is calibrated to that bar — pass gates honestly and the craft compounds

---

# RED FLAGS — Am I Going Wrong? (self-check monthly)
- [ ] Am I adding features before the gate passed? → Stop.
- [ ] Am I designing screens before Phase 2 is done? → Stop.
- [ ] Did I skip talking to real students this month? → Stop.
- [ ] Is AI making design decisions (not build decisions)? → Re-read AI boundary rule.
- [ ] Am I polishing visuals while the flow is untested? → Stop.
- [ ] Have I written zero decision log entries this week? → Case study is dying.

---

# DECISION LOG
| Date | Decision | Options | Why | What would change my mind |
|---|---|---|---|---|
| 2026-07-07 | Layered roadmap: v1 Collect+Find → v2 Shape → v3 Remember → v4 AI | Ship all 6 features at once | Solo builder capacity; trust before breadth | v1 unused after real launch |
| 2026-07-07 | Local-first, offline core | Cloud-first | Student devices/data limits; zero infra cost; differentiator | Device audit shows strong connectivity + high-end devices |
| 2026-07-07 | English only v1 | Bilingual | Scope control | Research shows English blocks target students |
| 2026-07-07 | Widen target hypothesis to grades 2–12 (from 8–12) | Keep 8–12; or 6–12 | Sateesh wants broader reach; treated as segments (2–5 / 6–8 / 9–12 / college), each with own kill condition | Phase 1 device audit or interviews show grades 2–5 lack devices, English, or the pain → re-narrow. Coach objection on record: 2–5 has a different buyer (parents) and different UX needs |
| 2026-07-07 | Global ambition; India stays beachhead + only research market for v1 | India-only; global-first | Sateesh's call. English-only + local-first + Play Store already travel globally at zero extra v1 cost; but all validation is India-based | If launch data shows organic non-India adoption with different behavior → research that market before designing for it. Coach note: "global" is a roadmap word, not a v1 claim |
| 2026-07-07 | Re-narrow target to grades 7–12 + college + competitive prep (from 2–12, same day) | Keep 2–12 | Sateesh's firsthand observation of his grade-2 daughter: printed syllabus/question sheets, parent-driven study, parent is the buyer — different product | Phase 1 shows younger students independently saving/retrieving digital material |
| 2026-07-07 | PARKED: syllabus-upload → mock-test → adaptive-teaching idea (from Q1 answer) | Build into Fold v1 | Conflicts with PRD non-goal "not a test-prep/question-bank app"; different user (parent), unvalidated; separate product idea at best | Phase 1 shows test-generation as the top unprompted pain across students |
| | | | | |
