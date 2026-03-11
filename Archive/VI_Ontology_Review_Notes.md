# VI Ontology Review Notes
**Document reviewed:** Visual_Intelligence_Ontology_v0.1.docx
**Review type:** Task C — Consistency Pass (Terminology, Gaps, Design Test, Redundancy)
**Date:** 2026-02-28
**Reviewer:** Claude (Cowork)
**Status:** Pre-work required before Task A (5×5 Matrix)

---

## SUMMARY

The ontology is architecturally strong. The definition, layer model, tracts, and core relationships form a coherent and useful framework. However, four categories of issues were found — two of which must be resolved before Task A begins to prevent them from propagating into the 5×5 matrix.

---

## REQUIRED PRE-WORK (resolve before Task A)

These issues will compound if the matrix is built on top of them.

### PRE-1 — Fix vocabulary violations in Section 4 Tract Relationships

Two relationships use verbs outside the approved 8-verb set:

| Location | Current verb | Issue | Recommended fix |
|---|---|---|---|
| Tract Relationships → Memory | **"stabilizes"** | Not in vocabulary | Replace with **"grounds"** — Memory grounds Object Identity in persistent observation |
| Tract Relationships → Feedback Loops | **"reshape"** | Not in vocabulary | Replace with **"directs ◄via►"** construction, or restructure as two approved relationships |

Corrected forms:
```
Memory ------grounds------► Object Identity
[Visual Objective] ------directs------► [Feature Extraction]  (via Semantic Interpretation feedback)
```

> **Why this matters:** The vocabulary constraint is the discipline that makes Section 4 useful. Two violations in the same section undermine the rule at the moment it's being established.

---

### PRE-2 — Fix the verb count error in Section 4 header

Section 4 states: *"Seven relationship verbs are used"*

The vocabulary table contains **eight** entries:
`feeds, enables, directs, informs, constrains, grounds, amplifies/suppresses, propagates through`

**Fix:** Change "Seven" to "Eight" in the Section 4 header text.

---

### PRE-3 — Resolve the orphaned "depends on" verb

`depends on` appears in the project's working vocabulary (COWORK_SETUP.md, under horizontal/composition) but is **absent from the Section 4 vocabulary table** and **unused in any relationship**.

**Decision required — two options:**

- **Option A (Recommended):** Add `depends on` to the Section 4 vocabulary table and use it in at least one relationship (e.g., `[Feature Embedding] ------depends on------► [Sensor Characteristics]`). This is a meaningful horizontal relationship that is currently missing.
- **Option B:** Remove `depends on` from the working vocabulary entirely and standardize on `informs` for horizontal influence.

Do not leave it in limbo — if it exists in the vocabulary, it should be used; if it is not used, it should not be in the vocabulary.

---

### PRE-4 — Fix the Feedback Loops tract structure (Section 3)

All four other tracts (Attention, Memory, Uncertainty, Calibration) are structured with five rows mapped to **L1 Channel → L2 Perception → L3 Representation → L4 Meaning → L5 Task**.

The Feedback Loops tract uses a different structure: **Top-down / Bottom-up / Lateral / External**.

This is conceptually interesting but will break the 5×5 matrix, which requires every tract to map to every layer.

**Fix:** Rewrite the Feedback Loops manifestations using the standard L1–L5 row format. The four feedback types (top-down, bottom-up, lateral, external) can be preserved as *examples within* each layer's cell, rather than as the primary structural axis.

Draft L1–L5 mapping for Feedback Loops:

| Layer | Manifestation |
|---|---|
| **Channel Layer (L1)** | Task expectations direct sensor configuration — exposure, focus, sampling rate adjust based on what higher layers need |
| **Perception Layer (L2)** | Semantic predictions from L4 reshape which features are extracted; unexpected features trigger re-detection |
| **Representation Layer (L3)** | Competing scene representations resolve against each other; scene graph updates propagate laterally |
| **Meaning Layer (L4)** | New observations cause belief revision; anomalies trigger re-evaluation of contextual inferences |
| **Task Layer (L5)** | System actions change the scene being observed, creating a closed action-perception loop |

---

## CONSISTENCY REVIEW FINDINGS

### 1. TERMINOLOGY

**Approved 8-verb set:** `feeds` · `enables` · `directs` · `constrains` · `depends on` · `informs` · `amplifies/suppresses` · `propagates through` · `grounds`

All relationships in the Vertical Spine, Task Spine, and Meaning Cluster use approved verbs correctly. The two violations are in the Tract Relationships subsection only (see PRE-1 above).

**Verdict:** ✅ Pass (after PRE-1 fixes)

---

### 2. GAPS

All concepts referenced in Section 4 relationships are defined in their home layers. No orphaned references found.

**One structural gap flagged:** The Feedback Loops tract (see PRE-4) cannot be cleanly mapped to the 5×5 matrix in its current form. This is not a missing concept — it is a missing structural alignment.

**Verdict:** ✅ Pass on concepts · ⚠️ Structural gap in Feedback Loops

---

### 3. DESIGN TEST — Layer 4 and Layer 5

Test applied: *Does this concept require "visual information in context" AND "defined objectives" to make sense? If a non-VI system could possess this concept, the definition needs tightening.*

#### Layer 4 — Meaning Layer

| Concept | Passes context anchor | Passes objectives anchor | Verdict |
|---|---|---|---|
| Semantic Interpretation | ✅ | ✅ | Pass |
| Contextual Inference | ✅ | ✅ | Pass |
| Affordance Recognition | ✅ | ✅ | Pass |
| Anomaly Detection | ✅ | ✅ | Pass |
| Causal Reasoning | ⚠️ | ⚠️ | **[?] Flag — see below** |
| World Model | ⚠️ | ⚠️ | **[?] Flag — see below** |
| Narrative Construction | ✅ | ⚠️ | **[?] Flag — see below** |

**[?] Causal Reasoning**
Current definition: *"Understanding why things appear or behave as they do"*
Issue: Causal reasoning is a general cognitive operation. A logic engine or language model reasons causally without visual information or defined objectives.
Suggested tightening: *"Understanding why visual events appear or entities behave as they do, within the context of the observed scene and the system's objectives"*

**[?] World Model**
Current definition: *"The system's representation of how the world works"*
Issue: Any AI system can have a world model. This definition does not anchor it to visual grounding.
Suggested tightening: *"The system's visually-grounded representation of how the world works — built from and continually updated by observed visual evidence"*

**[?] Narrative Construction**
Current definition: *"Assembling events over time into a coherent interpretation"*
Issue: Passes the context anchor (events unfolding = relational meaning) but is weak on defined objectives. A documentary film editor assembles events into a narrative; so does a news broadcast. Neither is a VI system.
Suggested tightening: *"Assembling observed visual events over time into a coherent interpretation in service of the system's task objectives"*

#### Layer 5 — Task Layer

| Concept | Passes context anchor | Passes objectives anchor | Verdict |
|---|---|---|---|
| Task Specification | ✅ | ✅ | Pass |
| Performance Criteria | ✅ | ✅ | Pass |
| Behavioral Policy | ✅ | ✅ | Pass |
| Action Selection | ✅ | ✅ | Pass |
| Task Decomposition | ✅ | ✅ | Pass |
| Contextual Constraints | ✅ | ✅ | Pass |
| Visual Objective | ⚠️ | ✅ | **[?] Minor flag — see below** |

**[?] Visual Objective (minor)**
Current definition: *"The goal a system is designed to achieve through vision"*
Issue: Passes both anchors directionally but does not explicitly require *contextual* visual interpretation — only that vision is involved. Slightly circular.
Suggested tightening: *"The goal a system is designed to achieve by interpreting visual information in context"* (directly embeds the anchoring phrase)

**Verdict:** ⚠️ 3 L4 definitions need tightening · 1 L5 definition is minor

---

### 4. REDUNDANCY

Three concept pairs are close enough to risk conflation by engineers:

**Pair 1: Tracking (L2) ↔ Object Identity (L3)**
- Tracking (L2): *the process* of maintaining entity identity across frames — a perceptual operation
- Object Identity (L3): *the persistent representation* of a specific entity — a structural artifact
- **Distinction is valid but thin.** The relationship `Memory ------grounds------► Object Identity` (after PRE-1 fix) helps anchor the difference. Recommend adding a cross-reference note to each definition: *"Tracking (L2) is the process; Object Identity (L3) is its representational output."*

**Pair 2: Temporal Model (L3) ↔ Narrative Construction (L4)**
- Temporal Model (L3): *how a scene changes* — structural, encoding-level
- Narrative Construction (L4): *what those changes mean* — interpretive, goal-relative
- **Distinction is real but not stated in either definition.** Without explicit contrast, engineers may implement Temporal Model and believe they have Narrative Construction. Recommend a cross-reference note.

**Pair 3: World Model (L4) ↔ Visual Schema (L3)**
- Visual Schema (L3): *learned or programmed templates* for expected scene configurations — pattern-level
- World Model (L4): *causal and relational understanding* of how the world works — meaning-level
- **Distinction is meaningful but currently implicit.** The definition of World Model (after tightening per Design Test) will sharpen this. No additional action needed beyond the PRE-work.

**Verdict:** ⚠️ 2 pairs need cross-reference notes · 1 pair resolves via definition tightening

---

## SWOT ANALYSIS

### Strengths
- The canonical definition is precise, load-bearing, and consistently applied throughout — a rare quality in ontologies at this stage
- The brain-inspired layer model gives engineers a mental model that is both memorable and grounded in well-understood architecture
- The two anchoring phrases ("visual information in context," "defined objectives") function as an effective design test — they are sharp enough to be discriminating
- The failure mode articulations for each tract immediately make the ontology useful for system evaluation, not just classification
- The relationship vocabulary is deliberately constrained to 8 verbs — this discipline is the ontology's most defensible structural feature
- 35 concepts across 5 layers with consistent definition format

### Weaknesses
- Two vocabulary violations in Tract Relationships (reshape, stabilizes) undermine the vocabulary discipline at the moment it is being demonstrated
- Counting error in Section 4 header erodes document credibility
- Feedback Loops tract is structurally inconsistent with the other four — cannot be mapped cleanly to the 5×5 matrix without rework
- Three L4 definitions (Causal Reasoning, World Model, Narrative Construction) are under-anchored to the VI definition and would fail the design test as written
- "depends on" is orphaned between the working vocabulary and the document — creates silent ambiguity about whether it is available for use

### Opportunities
- The 5×5 matrix (Task A) will transform the ontology from descriptive to prescriptive — 25 cells giving engineers concrete implementation targets and failure symptoms
- The boundary definitions (Task B) will naturally force tightening of the under-anchored L4 concepts by requiring explicit contrast with CV, machine vision, and AI vision
- The design test checklist implicit in Section 1 could be extracted as a standalone evaluation tool: a one-page "Is this a VI system?" decision framework
- The relationship vocabulary, once clean, could support a formal ontology derivation (OWL/RDF) for computational use

### Threats
- Vocabulary drift is the primary risk as Sections 5 and 6 are added — without a strict gate on the 8-verb set, new relationships will introduce ad hoc verbs (reshape and stabilizes are proof of concept)
- The Feedback Loops inconsistency, if carried unresolved into the 5×5 matrix, will produce a structurally incoherent section that undermines the whole matrix
- The orphaned "depends on" verb will cause ambiguity in future authoring sessions — authors may use it (because it is in the working vocabulary) or avoid it (because it is not in the document) unpredictably

---

## RECOMMENDED ACTION SEQUENCE

1. **Resolve PRE-1 through PRE-4** before beginning Task A (see Required Pre-Work above)
2. **Tighten the three L4 definitions** (Causal Reasoning, World Model, Narrative Construction) using the suggested language above
3. **Add cross-reference notes** to Tracking/Object Identity and Temporal Model/Narrative Construction pairs
4. **Proceed to Task A** (5×5 Tract Matrix) — document will be clean and matrix-ready

---

*Review produced by Claude (Cowork) · Task C · Do not modify the .docx — this file is the review output only*
