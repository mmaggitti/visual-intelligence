# Visual Intelligence Ontology — Cowork Setup Guide

> **Purpose:** Read this file at the start of every session. It orients you to the project, its current state, the taxonomy, and the ways of working that govern every contribution.

*Last updated: March 2026 — v0.20 ontology, 85 use cases*

---

## 1 — What This Project Is

This is an **ontology and collateral library** for a professional practice called **Visual Intelligence (VI)**. The goal is to define VI rigorously as a distinct engineering discipline, differentiate it clearly from adjacent fields, and produce a suite of usable materials — a reference ontology, use case library, assessment framework, practice narrative, SysML architecture, and more.

All work is **in service of a practitioner** — someone who builds, sells, and architects VI systems. Every definition, taxonomy entry, and model must be actionable: it should tell an engineer something they can use to make better decisions.

---

## 2 — Domain Definition

### The Definition of Visual Intelligence

> **"Visual Intelligence is the capacity of an engineered system to interpret visual information in context and act in service of defined objectives — inclusive of a range of technologies, skillsets, and abstractions that connect digital data to the physical world."**

> *VI is the meta-discipline of engineered seeing. It encompasses Machine Vision, Computer Vision, AI Vision, and their underlying AI Foundations — treating each as a constituent part of a larger, goal-accountable system.*

Two phrases are **non-negotiable anchors** in all work:

- **"visual information in context"** — meaning is always relational, never absolute. An isolated pixel value is not VI. A pixel value interpreted against a calibrated world model, a semantic scene, or a task state is VI.
- **"defined objectives"** — the system is always accountable to a goal. A system that perceives but does not serve an objective is not VI.

### What VI Is NOT

VI is a **meta-discipline** that spans and integrates adjacent fields. It is not any one of them:

| Field | What it covers | What it lacks vs. VI |
|---|---|---|
| **Machine Vision (MV)** | Pixel-level sensing, hardware, optics, signal processing | Semantic meaning, task accountability, world modelling |
| **Computer Vision (CV)** | Pattern recognition, object detection, feature extraction | Full signal-to-decision pipeline, calibrated world models |
| **AI Vision (AIV)** | Deep learning models, neural perception, learned representations | System integration, physical calibration, real-world accountability |
| **Artificial Intelligence (AI)** | Reasoning, planning, language, decision-making | Grounding in visual input, perception pipeline |
| **Agentic Intelligence** | Goal-directed autonomous planning and multi-step action | Visual grounding — agency without visual context is not VI |

**VI is the integration layer.** It requires at least some contribution from MV and/or CV, and may include AIV and AI depending on the problem. The taxonomy uses these as **foundations**, not as substitutes for VI.

---

## 3 — Taxonomy Reference

These taxonomies are the canonical reference for all files. Any change to a taxonomy entry must be propagated across the ontology docx, the use case library (xlsx), and the use case map (jsx).

### 3.1 — Cognitive Layers (L0–L6)

The Cognitive Layer answers: *"How deep into the interpretation pipeline does this system go?"*

| ID | Name | Defining Question | Anchor Concept |
|---|---|---|---|
| **L0** | Signal | What is the raw physical input? | Substrate / sensor physics |
| **L1** | Feature | What low-level patterns are detectable in the signal? | Edge, gradient, texture |
| **L2** | Object | What discrete entities are present? | Detection, classification |
| **L3** | Scene | How are entities arranged relative to the observer? | Egocentric spatial layout |
| **L4** | World | How does this map to a calibrated, observer-independent model? | Allocentric / metric world model |
| **L5** | Sequence | How does this evolve over time toward a goal? | Temporal reasoning, Agentic AI |
| **L6** | Causality | Why did this happen, and what will happen next? | Causal inference, frontier AI |

**Key distinctions to preserve:**
- L3 is egocentric (relative to the camera/observer). L4 is allocentric (real-world coordinates, calibrated). A system needs explicit calibration (SLAM, CT reconstruction, WCS astrometry, DICOM coordinates) to claim L4.
- L0 is the boundary case for non-electromagnetic sensing (e.g. particle ionisation, radar raw signal). These sit at L0 if they feed a reconstruction pipeline, not higher.
- L5–L6 are frontier territory; use carefully.

### 3.2 — Problem Types

The Problem Type answers: *"What kind of output does this system produce?"*

| Type | Output | Defining Question | Boundary Test |
|---|---|---|---|
| **Identify** | A categorical label | "What is this?" | Is the output a class label / identity claim? |
| **Reconstruct** | A physical property or model | "What is the geometry / structure / state of this?" | Does the output describe a measurable real-world property? |
| **Evaluate** | A norm-relative judgment | "Does this meet a standard?" | Is there an external reference the output is judged against? |
| **Predict** | A future-state claim | "What will happen?" | Does the output describe a future state, not a current one? |
| **Control** | An action or command | "What should the system do?" | Does the output directly drive actuator or workflow behaviour? |

**Key distinctions to preserve:**
- Identify is categorical (class membership). Reconstruct is physical/metric (a measurement or model). They are often confused — the test is whether the output is a label or a quantity.
- Evaluate requires a norm or standard (a spec, a threshold, a rule). Pure detection without a pass/fail standard is Identify or Reconstruct.
- A single physical system may produce multiple Problem Types (e.g. a CT scanner: machine = Reconstruct; checkpoint operator = Evaluate). When this occurs, create separate use cases.

### 3.3 — Foundation Taxonomy

Foundations describe which sub-disciplines contribute to a VI system. Assigned as a list, not a single value.

| Foundation | Scope | Layer Range |
|---|---|---|
| **MV** | Machine Vision — sensing, optics, signal physics | L0–L4 |
| **CV** | Computer Vision — pattern recognition, feature extraction, detection | L1–L4 |
| **AIV** | AI Vision — deep learned models, neural perception | L1–L5 |
| **AI** | Artificial Intelligence — reasoning, planning, language, decision | L5–L6 |
| **VI** | Visual Intelligence — meta-label for the integrated system | All |

### 3.4 — Intelligence Mechanisms

The ontology (Section 4) defines **17 intrinsic mechanisms** that describe how a VI system extends beyond a baseline feedforward pipeline toward adaptive intelligence. They are grouped into four families:

| Group | Mechanisms |
|---|---|
| **Behavioral** | Attention, Memory, Goal Tracking, Feedback Loops, Anticipation, Adaptation |
| **Representational Quality** | Output Conditioning, Uncertainty Management, Logical Coherence, Invariance, Resilience |
| **Integration & Encoding** | Data Fusion, Multimodal Processing, Semantic Encoding |
| **System Governance** | Interpretability, Resource Optimisation, Bounded Operations |

Intelligence Mechanisms are **orthogonal to Cognitive Layers** — a system may implement any combination at any layer depth. They are not prerequisites for VI; a fixed feedforward pipeline with none of them is a valid VI system.

---

## 4 — Current Project State

### Ontology Document

| File | Status |
|---|---|
| `Visual_Intelligence_Ontology_v0.13.docx` | **Active working document** |
| `Visual_Intelligence_Ontology_v0.12.docx` | Previous version — retained for reference |
| `Visual_Intelligence_Ontology_v0.6.docx` | Older reference version |

**v0.13 section structure:**

1. Definition of Visual Intelligence ✅
2. Problem Types (5 types, full detail tables) ✅
3. Cognitive Layer Architecture (L0–L6, full detail tables) ✅
4. Intelligence Mechanisms (17 mechanisms, 4 groups) ✅
5. Core Relationships (Problem Type × Cognitive Layer matrix) ✅
6. Boundary Definition ✅ *(Cognitive Layer Anchor Map; 5 adjacent fields including Agentic Intelligence)*

> **Note:** The Status & Next Steps section was removed from the ontology in v0.13 and its content is now maintained in this file (Section 6 below).

### Use Case Library

| File | Count | Status |
|---|---|---|
| `VI_Use_Case_Library.xlsx` | 85 use cases | ✅ Current |
| `VI_Use_Case_Map.jsx` | 85 use cases | ✅ Current |

**Use case sources (dot colour on map):**
- **Library** (slate `#334155`) — general use cases, no specific project context
- **Credential** (sky blue `#0EA5E9`) — use cases tied to real-world delivery
- **Advanced Imaging** (violet `#8B5CF6`) — specialist imaging domains (CT, MRI, astronomy, particle physics)

**Domains covered:** Manufacturing, Logistics, Healthcare, Retail, Transportation, Security, Infrastructure, Science/Research, Sports, Energy, Agriculture, Construction, Professional Services

### Collateral Library

| File | Description | Status |
|---|---|---|
| `VI_Visualizations_Library.pptx` | Slide deck of VI diagrams and visuals | ✅ |
| `VI_Assessment_Framework.docx` | VI readiness/capability assessment tool | ✅ — needs revalidation against v0.13 |
| `VI_Practice_Narrative.docx` | Narrative overview of the VI practice | ✅ — needs taxonomy reference update |
| `VI_Practice_Roadmap.docx` | Development roadmap for the practice | ✅ — confirm alignment with current scope |
| `VI_Client_Challenges.docx` | Common client-facing challenge patterns | ✅ — validate against current use case library |
| `VI_Trends_Narrative.docx` | VI trends and market landscape | ✅ — validate currency |
| `VI_Tech_Vendor_Library.xlsx` | Technology vendor reference library | ✅ |
| `VI_Skillsets_Resourcing.docx` | Roles, skills, and resourcing guide | ✅ — confirm roles map to current foundation taxonomy |
| `VI_Ontology_Summary.docx` | One-page ontology summary | ✅ Updated for v0.13 |
| `VI_Ontology_Review_Notes.md` | Consistency review notes | ❌ Deprecated — outdated artifact, ignore |

### SysML Architecture

| Files | Status |
|---|---|
| `vi_*.sysml` (9 files) + `VI_SysML_*.svg` (9 files) + `VI_SysML_Architecture_Guide.docx` | ✅ Complete set — needs validation against v0.13 Cognitive Layer model |

SysML diagrams: Package, Block Definition, Internal Block, Use Case, Activity, Sequence, State Machine, Parametric, Requirement.

---

## 5 — Ways of Working

These are the operating principles that have emerged through this project. Follow them in every session.

### 5.1 — Show Before You Build

Before executing any section-level addition, structural change, or new file, **surface your plan first**. Show:
- What you intend to do
- Which files will be affected
- Any decision points where the outcome is ambiguous

Wait for explicit approval before proceeding. This prevents wasted effort and protects against logical drift across the many interconnected files.

> **Exception:** Small, unambiguous edits (a label rename, a typo fix, appending a row to a table with a fully specified value) can proceed without pre-approval.

### 5.2 — Ask Pointed Questions, Not Open Ones

When you need input, ask **specific, bounded questions** — not "how should I approach this?" but "should this be L3 or L4, given that the system uses egocentric scene coordinates but is calibrated to a physical metric space?" Present your own reasoned recommendation alongside the question. The user should be able to answer with a choice, not a paragraph.

Use `AskUserQuestion` for multi-choice decisions before starting significant work.

### 5.3 — Versioning Protocol

- **Never overwrite** a working file without creating a versioned copy first
- Increment version numbers semantically: `v0.13` → `v0.14` for section-level additions; a full taxonomy restructure warrants `v1.0`
- The highest-numbered `.docx` is always the active document
- Keep the previous version in the folder for one session as a rollback option

### 5.4 — Logical Consistency Across Files

The taxonomy exists in **three places simultaneously**: the ontology docx, the use case library xlsx, and the use case map jsx. **Any change to a taxonomy entry must be propagated to all three.** This is non-negotiable.

Before adding a new Cognitive Layer, Problem Type, or Foundation, identify every file that references it and plan the update holistically.

Consistency checks to run mentally before any taxonomy change:
- Does this new entry have at least 2–3 concrete use cases that couldn't fit anywhere else?
- Does it change the layer range of any existing foundation (MV/CV/AIV/AI)?
- Does it require renaming any column header in the xlsx?
- Does it require new logic in the jsx (new color, new filter option, new axis label)?

### 5.5 — Semantic Clarity

Every term introduced must be rigorously defined. The standard for a definition is:
1. **Positive**: what the concept IS
2. **Negative**: what it is NOT (the boundary)
3. **Decision criteria**: a test a practitioner can apply without needing to ask

Avoid definitions that are true but vacuous ("L4 is the layer where the system has a world model" is vacuous without specifying what a world model requires). Prefer operational definitions: "L4 requires that the system's spatial output be expressed in a coordinate frame that is independent of observer position — i.e., a second observer in a different location would produce the same output."

### 5.6 — Contextual Fit

New material must fit the existing register and style. The VI ontology is written for **sophisticated practitioners**, not for academic reviewers or general audiences. It is:
- Technically precise but not jargon-heavy
- Action-oriented ("what does an engineer do with this?")
- Concise — each concept earns its paragraph

When adding examples, prefer **real, named systems** where possible (CT scanner, MRI, HI-SCAN 6040 CTiX, SLAM-based robot) over invented ones. Concrete examples are more useful than abstract ones.

### 5.7 — File Editing Protocol for .docx

The docx skill uses an unpack → edit XML → repack pipeline. Key rules:
- Always unpack the **current highest-versioned** docx before editing
- Test XML validity before repacking — bare `&` characters in `<w:t>` content will break the document (use `&amp;`)
- Section boundary detection: use character-position search (`content.find(marker)`) combined with `content.rfind("\n    <w:p>", 0, pos)` to find paragraph starts. Line-based slicing is fragile.
- Always save the output as a new version number — never overwrite the source

### 5.9 — Roadmap Management

A living project roadmap is maintained at `VI_Project_Roadmap.md`. **When you identify a task that cannot or should not be completed in the current session, add it to the roadmap immediately rather than deferring or forgetting it.**

Add an item to the roadmap when any of these conditions apply:

- **Scope creep risk** — completing the task would derail the current work in progress
- **Complexity threshold** — the task is too large or multi-step to complete in a single session
- **Insufficient context** — the task requires more thought, research, or a decision from the user before it can be approached
- **Dependency** — the task depends on another piece of work that isn't done yet
- **Nice-to-have** — the idea is worth keeping but not urgent

When adding a roadmap item:
1. Open `VI_Project_Roadmap.md` and add the item under the most appropriate category
2. Write the item as a clear, actionable task (what needs to be done, not just a topic)
3. Add a brief note on *why* it is deferred (optional but helpful for context)
4. Tell the user what you added so they can see the record

This keeps the session focused and ensures nothing falls through the cracks across multi-session work.

### 5.8 — Cross-File Sync for JSX + XLSX

The `VI_Use_Case_Map.jsx` and `VI_Use_Case_Library.xlsx` must stay in sync. When adding new use cases:
1. Add to xlsx first (easier to verify the data structure)
2. Then add to the jsx DATA array in the correct Problem Type section (comment-delimited: `// ── Identify ──`, `// ── Reconstruct ──`, etc.)
3. Verify total count matches: `grep -c '"UC-' VI_Use_Case_Map.jsx`
4. Verify source color is defined in `SOURCE_COLORS` if the new use case introduces a new source value

---

## 6 — Pending Work

*This section is the canonical status tracker for the project — the ontology document no longer contains a Status section.*

### Ontology Internal
- ✅ All sections complete in v0.13 (Sections 1–6)
- ✅ VI Ontology Summary (one-pager) updated for v0.13

### Supplementary Outputs
- ▢ VI Collateral Library — consolidated reference index of all project outputs

### Practice Materials
- ▢ VI Practice Narrative — update references to current taxonomy (v0.13)
- ▢ VI Practice Roadmap — confirm alignment with current scope

### Technical Outputs
- ▢ VI Client Challenges — validate against current use case library
- ▢ VI Trends Narrative — validate currency
- ▢ VI Architecture Guide — review against v0.13 Cognitive Layer model
- ▢ VI SysML files — validate block and layer names against L0–L6
- ▢ VI Skillsets Resourcing — confirm roles map to current foundation taxonomy
- ▢ VI Assessment Framework — revalidate scoring rubric against Cognitive Layers, Problem Types, and Intelligence Mechanisms

---

## 7 — Project Folder Structure (Current)

```
/01 Visual Intelligence Ontology/
  ├── COWORK_SETUP.md                          ← this file — read first
  │
  ├── — ONTOLOGY ———————————————————————————
  ├── Visual_Intelligence_Ontology_v0.13.docx  ← active ontology document
  ├── Visual_Intelligence_Ontology_v0.12.docx  ← previous version
  ├── Visual_Intelligence_Ontology_v0.6.docx   ← older reference version
  ├── VI_Ontology_Summary.docx                 ← one-pager (updated for v0.13)
  │
  ├── — USE CASES ——————————————————————————
  ├── VI_Use_Case_Library.xlsx                 ← 85 use cases, structured data
  ├── VI_Use_Case_Map.jsx                      ← interactive React map (85 UCs)
  │
  ├── — PRACTICE COLLATERAL ————————————————
  ├── VI_Practice_Narrative.docx
  ├── VI_Practice_Roadmap.docx
  ├── VI_Client_Challenges.docx
  ├── VI_Trends_Narrative.docx
  ├── VI_Assessment_Framework.docx
  ├── VI_Skillsets_Resourcing.docx
  ├── VI_Tech_Vendor_Library.xlsx
  ├── VI_Visualizations_Library.pptx
  │
  └── — SYSML ARCHITECTURE ——————————————————
      ├── VI_SysML_Architecture_Guide.docx
      ├── vi_block_definition.sysml + VI_SysML_Block_Definition.svg
      ├── vi_package_diagram.sysml  + VI_SysML_Package_Diagram.svg
      ├── vi_internal_block.sysml  + VI_SysML_Internal_Block.svg
      ├── vi_use_case.sysml        + VI_SysML_Use_Case.svg
      ├── vi_activity.sysml        + VI_SysML_Activity.svg
      ├── vi_sequence.sysml        + VI_SysML_Sequence.svg
      ├── vi_state_machine.sysml   + VI_SysML_State_Machine.svg
      ├── vi_parametric.sysml      + VI_SysML_Parametric.svg
      └── vi_requirement.sysml     + VI_SysML_Requirement.svg
```

---

## 8 — Sample Task Prompts

Use these as starting prompts when opening a Cowork session on this folder.

---

### TASK — Add Use Cases to the Library

```
Read COWORK_SETUP.md to orient yourself. I want to add the following use cases to the VI library:
[LIST USE CASES HERE]

For each use case, propose:
- Problem Type (Identify / Reconstruct / Evaluate / Predict / Control)
- Primary Cognitive Layer (L0–L6) with justification
- Layer Range
- Foundations (MV / CV / AIV / AI)
- Domain
- Source

Apply Einstein's Constraint: if a use case is a trivial variant of an existing one, flag it rather
than adding a duplicate. Show me your proposed entries before updating any files.

Once approved, update both VI_Use_Case_Library.xlsx and VI_Use_Case_Map.jsx, and verify the total count.
```

---

### TASK — Consistency Audit

```
Read COWORK_SETUP.md, then read Visual_Intelligence_Ontology_v0.13.docx and VI_Use_Case_Library.xlsx.

Perform a consistency audit across both:
1. Are all Cognitive Layer names (L0–L6) used consistently between the two files?
2. Are all Problem Type definitions in the ontology consistent with how they are applied in the use cases?
3. Are there any use cases whose Primary Layer or Problem Type appears mis-classified against the
   decision criteria in the ontology?
4. Flag any taxonomy terms in the xlsx that are not defined in the ontology.

Produce your findings as a review note — do not modify any files. Flag uncertain cases with [?].
```

---

### TASK — Update a Collateral Document

```
Read COWORK_SETUP.md to orient yourself, then read Visual_Intelligence_Ontology_v0.13.docx.

Your task is to update [DOCUMENT NAME] to reflect the current v0.13 taxonomy and ontology structure.

Before making any changes:
- Read the existing document fully
- Identify every reference to old layer names, old section numbers, or superseded concepts
- Show me a summary of what needs to change
- Flag any content decisions that are ambiguous

Wait for approval before writing any new content. Save output as a new versioned file.
```

---

*This file should be updated at the end of any session that changes the project structure, taxonomy, or file inventory.*
*Generated / updated in Claude Cowork — March 2026*
