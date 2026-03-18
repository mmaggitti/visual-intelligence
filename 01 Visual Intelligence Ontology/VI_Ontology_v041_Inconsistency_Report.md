# VI Ontology v0.41 — Inconsistency Review & Remediation Plan

*Reviewed against v0.39 as the authoritative reference.*
*All line numbers reference the pandoc-extracted markdown, not the .docx directly.*

---

## Summary

| Category | Issues Found | Priority |
|----------|-------------|----------|
| Table of Contents | Entirely outdated — wrong order, 6 sections missing | HIGH |
| Version number | Header still reads "0.32" | HIGH |
| Section 1.3 cross-references | 7 wrong section numbers | HIGH |
| Section 1 — missing content from v0.39 | Sections 1.4, 1.5, and revised 1.6 absent | MEDIUM |
| Section 9 H2 numbering bug | H2s still read "11.1" and "11.2" | HIGH |
| Body cross-references (6 locations) | Wrong section numbers in running text | MEDIUM |
| Section 7 internal self-references (2 locations) | "8.1.6" and "3.1.6" should both be "7.1.6" | MEDIUM |
| Section 18 certification reference | "Section 15.2" should be "Section 18.x" | LOW |
| Section 19 use-case taxonomy reference | "Section 11" should be "Section 2" or "Section 6" | LOW |

---

## Issue 1 — Table of Contents (HIGH)

**Location:** Opening pages, "Contents" block

**Problem:** The ToC is entirely from v0.38. It lists 14 sections in v0.38's old order and is missing 6 sections (Business Logic Taxonomy, Solution Delivery Models, Systems Architecture, Value Creation, VI Evaluation, Content Authenticity, and VIPRE).

**Current (wrong):**
```
1. Introduction
2. Problem Types
3. VI Solution Stack
4. Solution Delivery Models          ← old v0.38 order
5. Deployment Environments
6. Organisational Context
7. Semantic Abstractions
8. CV Tasks
9. Logic Families
10. Boundary Definition
11. Core Relationships
12. Intelligence Mechanisms
13. Industry Verticals
14. VI System Lifecycle
[STOPS — 6 sections missing]
```

**Target (v0.39 format with Part I / Part II structure):**
```
Part I — The VI Framework

1. Introduction
   Defines visual intelligence and its three subfields (MV, CV, AIV),
   establishes the foundation taxonomy, and explains how this ontology is organized.

2. Problem Types
   Six output-centric categories that define what a VI system produces:
   Identify, Measure, Evaluate, Predict, Control, and Generate.

3. VI Solution Stack
   Five architectural layers common to every VI deployment: Capture, Compute,
   Data, Intelligence, and Interface.

4. Semantic Abstractions
   Seven semantic layers (L0 Signal through L6 Causality) providing the
   conceptual depth hierarchy for VI outputs.

5. CV Tasks
   Forty-nine canonical computer vision tasks across seven families, each
   mapped to its natural semantic layer depth and primary logic family.

6. Business Logic Taxonomy
   The translation layer between Intelligence outputs and operational
   behaviour — 52 business logic types across ten functional groups.

7. Logic Families
   Six computational logic families from deterministic rule-based systems
   through foundation models, with intelligence profiles and a cross-family
   comparison matrix.

8. Intelligence Mechanisms
   Seventeen mechanisms across four groups, anchored in biological vision as
   a benchmark for understanding VI capability and limitation.

9. Core Relationships
   Two cross-reference structures: the Semantic Abstraction Chain and the
   Problem Type × Semantic Abstraction Matrix.

10. Boundary Definition
    Defines the scope of visual intelligence as a practice and maps its
    application across five operational domains.

Part II — VI in Practice

11. Deployment Environments & Design Requirements
    Eight Deployment Environments and fifteen Design Requirements across three
    families — System, Model, and Commercial.

12. Solution Delivery Models
    Taxonomy of how VI solutions are packaged and delivered, with a shared
    responsibility map across deployment models.

13. Organisational Context
    Organization Types, Activities, and Functions — the deployment context
    across five Organization types and twelve functions.

14. Industry Verticals
    Thirty industry verticals with scope summary. Full use case matrices in
    companion VI Business Applications Reference document.

15. VI System Lifecycle
    A generalised six-step lifecycle for VI systems across three phases,
    synthesising twenty source frameworks.

16. Systems Architecture & Engineering Foundations
    Systems engineering reference covering MBSE/SysML, MLOps lifecycle,
    robustness control loops, and containerisation patterns.

17. Value Creation & Measurement
    Value measurement frameworks including value-flow analysis, business case
    templates, ROI/TCO models, and a four-level maturity model.

18. VI Evaluation, Validation & Certification
    Evaluation frameworks for VI systems covering accuracy metrics,
    robustness testing, and certification pathways.

19. Content Authenticity & Provenance Standards
    Standards and mechanisms for establishing visual content provenance and
    detecting AI-generated or manipulated imagery.

20. Privacy-Preserving Visual Intelligence (VIPRE)
    Nine privacy-preserving technologies for VI systems, from federated
    learning and differential privacy to zero-knowledge proofs.
```

**Action:** Replace the entire static ToC block with the above content.

---

## Issue 2 — Version Number (HIGH)

**Location:** Cover / header area, line 5

**Current:** `Version 0.32 | All sections complete`

**Fix:** `Version 0.41 | All sections complete`

---

## Issue 3 — Section 1.3 Cross-References (HIGH)

**Location:** Section 1.3 "How this ontology is organized: seven structural frameworks"

**Problem:** All section references inherited from v0.38 — completely wrong for v0.41 section ordering. Seven corrections needed:

| Current text | Current ref | Correct ref | What Section X is in v0.41 |
|---|---|---|---|
| Design Requirements | Section 5 | **Section 11** | Section 5 = CV Tasks |
| VI Application Domains | Section 9.1 | **Section 10** | Section 9 = Core Relationships |
| Semantic Abstraction | Section 6 | **Section 4** | Section 6 = Business Logic Taxonomy |
| CV Tasks | Section 7 | **Section 5** | Section 7 = Logic Families |
| Intelligence Mechanisms | Section 11 | **Section 8** | Section 11 = Deployment Environments |
| Logic Families | Section 8 | **Section 7** | Section 8 = Intelligence Mechanisms |
| Solution Delivery Models | Section 4 | **Section 12** | Section 4 = Semantic Abstractions |

**Note on "VI Application Domains (Section 9.1)":** This was a pre-existing error in v0.38. "Application Domains" as described in this sentence (characterised by Design Requirements) belongs conceptually in Section 11 (Deployment Environments & Design Requirements). Recommend changing to "Section 11."

---

## Issue 4 — Section 1: Missing Content from v0.39 (MEDIUM)

**Problem:** v0.41 is missing three subsections that v0.39 added to Section 1. The current v0.41 Section 1 has: 1.1, 1.2, 1.2.1, 1.3, 1.4 (Design Test — older v0.38 version).

**v0.39 has additionally:**

**Section 1.4** — "How This Ontology Is Organized" — explains the Part I / Part II structure in prose:
> *Part I — The VI Framework — provides the definitional and classificatory structures: Problem Types, the Solution Stack, Semantic Abstractions, CV Tasks, Business Logic Taxonomy, Logic Families, Intelligence Mechanisms, and Boundary Definitions... Part II — VI in Practice — addresses how VI systems are deployed, governed, and valued...*

**Section 1.5** — "Companion Document Library" — lists the supporting reference documents.

**Section 1.6** — "Design Test" (v0.39 version, with updated section references for current numbering):
> *What Problem Type does this system address? (Section 2)*
> *At what Semantic Abstraction does it need to operate? (Section 4)*
> *Which Logic Family implements the core reasoning? (Section 7)*
> *What Intelligence Mechanisms does the system require? (Section 8)*
> *Does the Deployment Environment impose constraints? (Section 11)*

The current v0.41 "1.4 Design Test" is the shorter v0.38 version which does not include section references and omits the closing "If the answer to any question is unclear, the system is not ready to build" framing.

**Action:** Insert v0.39's 1.4, 1.5, and 1.6 content into Section 1, updating section refs to v0.41 numbers. This would shift "Design Test" from subsection 1.4 to 1.6, and renumber the existing 1.4 block.

---

## Issue 5 — Section 9 H2 Numbering Bug (HIGH)

**Location:** Section 9 — Core Relationships

**Problem:** The H2 sub-headings still read "11.1 Semantic Abstraction Chain" and "11.2 Problem Type × Semantic Abstraction Matrix." They should read "9.1" and "9.2."

This was missed by the automated renumbering script because these paragraphs use a bold Body A style without an explicit `sz=28` tag — the renumbering pattern only matched paragraphs with explicit font size declarations.

**Fix:** Direct XML find-and-replace:
- `11.1  Semantic Abstraction Chain` → `9.1  Semantic Abstraction Chain`
- `11.2  Problem Type` → `9.2  Problem Type`

*(Two occurrences in total — one heading each.)*

---

## Issue 6 — Body Cross-References (MEDIUM)

Six additional wrong section references in running body text:

| Section | Location | Current | Fix | Context |
|---------|----------|---------|-----|---------|
| 3 (VI Solution Stack) | Logic Families description | Section 8 | **Section 7** | "Logic Families taxonomy (Section 8) characterises…" |
| 4 (Semantic Abstractions) | Semantic Abstraction stack description | Section 11 | **Section 8** | "Intelligence Mechanisms described in Section 11" |
| 8 (Intelligence Mechanisms) | Biological vision intro | Section 11 | **Section 8** | "17 Intelligence Mechanisms defined in Section 11" |
| 11 (Deployment Environments) | Opening paragraph | Section 5 | **Section 11** | "Section 5 captures this variation across two complementary structures" — self-referencing error |
| 11 (Deployment Environments) | Design Requirements table intro | Section 5.1 | **Section 11.1** | "Deployment Environment matrix in Section 5.1 indicates…" |
| 12 (Solution Delivery Models) | Stack Assembly Framework | Section 4.1 | **Section 12.1** | "Solution Delivery Models (Section 4.1) relate to one another" |

---

## Issue 7 — Section 7 Internal Self-References (MEDIUM)

**Location:** Section 7 (Logic Families) — two occurrences referencing the Niche & Frontier sub-family detail

**Current (occurrence 1):** `see Section 8.1.6 for sub-family details`
**Current (occurrence 2):** `consulting the sub-family definitions in Section 3.1.6`

Both refer to Section 7.1.6 (Niche & Frontier sub-family definitions within Logic Families itself). In v0.38, Logic Families was Section 9, so the reference was "9.1.6." After reordering, the H2 subsections were correctly renumbered to 7.1.x, but the inline text references were not updated.

**Fix:**
- `Section 8.1.6` → `Section 7.1.6`
- `Section 3.1.6` → `Section 7.1.6`

---

## Issue 8 — Section 18 Certification Context Reference (LOW)

**Location:** Section 18 (VI Evaluation) — benchmarks table, NIST FRVT row

**Current:** `See Section 15.2 for certification context`

**Problem:** Section 15 is VI System Lifecycle. Section 15.2 is "Source Frameworks" (a subsection of Lifecycle). The certification context is in Section 18 itself.

**Fix:** `See Section 18.4 for certification context` (Section 18.4 = "Level 3 — Regulatory Certification")

---

## Issue 9 — Section 19 Use Case Taxonomy Reference (LOW)

**Location:** Section 19 (Content Authenticity) — synthetic media detection paragraph

**Current:** `See Section 11 for the use case taxonomy mappings for UC-125 through UC-128`

**Problem:** Section 11 = Deployment Environments. UC-125 through UC-128 are content authenticity use cases — they appear within Section 19 itself or in Section 2/6 (Problem Types / Business Logic Taxonomy).

**Fix:** Change to `See Section 19.6 for the use case taxonomy mappings for UC-125 through UC-128` (Section 19.6 = "Related Use Cases") or remove the cross-reference if the UCs are listed in this same section.

---

## Issue 10 — Section 18 Problem Type Matrix Reference (LOW)

**Location:** Section 18 (VI Evaluation) — metrics table preamble

**Current:** `maps each VI Problem Type (from Section 11.2) to its primary evaluation metrics`

**Problem:** Section 11.2 = Design Requirements. The Problem Type × Semantic Abstraction Matrix is in Section 9.2 (Core Relationships), and Problem Types themselves are defined in Section 2.

**Fix:** `maps each VI Problem Type (from Section 2) to its primary evaluation metrics`

---

## Recommended Fix Sequence

| Order | Issue | Method | Complexity |
|-------|-------|--------|------------|
| 1 | Version number (Issue 2) | XML find-and-replace "0.32" → "0.41" | Simple |
| 2 | Section 9 H2 numbering (Issue 5) | XML find-and-replace "11.1" / "11.2" in Section 9 block | Simple |
| 3 | Section 7 self-references (Issue 7) | XML find-and-replace × 2 | Simple |
| 4 | Section 1.3 cross-refs (Issue 3) | XML find-and-replace × 7 | Simple |
| 5 | Body cross-references (Issue 6) | XML find-and-replace × 6 | Simple |
| 6 | Issues 8, 9, 10 | XML find-and-replace × 3 | Simple |
| 7 | Table of Contents (Issue 1) | Replace ToC XML block | Moderate |
| 8 | Section 1 missing content (Issue 4) | Insert 3 new subsections from v0.39 | Moderate |

---

*Total automated fixes: 19 string replacements + 1 ToC block replacement + 1 Section 1 content insert*
