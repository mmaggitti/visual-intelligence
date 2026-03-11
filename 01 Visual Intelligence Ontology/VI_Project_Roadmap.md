# Visual Intelligence Project — Roadmap & Pending Work

> **Purpose:** Single source of truth for all outstanding tasks across the VI ontology project and related outputs.
> **Last updated:** March 2026 — reflects ontology v0.32

---

## How to Use This File

- **Status symbols:** `✅` Complete · `🔄` In progress · `▢` Pending · `💡` Idea / future consideration
- Update this file at the end of any session that completes, adds, or reprioritises tasks.
- For ontology edits, always follow the versioning protocol in `COWORK_SETUP.md` (unpack → edit → repack, new version number).

---

## 1 — Ontology Document (`Visual_Intelligence_Ontology_v0.xx.docx`)

### Completed
- ✅ Section 1 — Introduction (Definition, Foundation Taxonomy, How the ontology is organised) — v0.13
- ✅ Section 2 — Problem Types (5 output-centric categories) — v0.13
- ✅ Section 3 — VI Solution Stack (Capture layer deep with 8 sub-types, event-based cameras, Compute / Data / Intelligence / Interface layers) — v0.17–v0.19, **reordered to position 3 in v0.25**
- ✅ Section 4 — Solution Delivery Models (Delivery Model Taxonomy, Shared Responsibility Map, Vendor Types) — v0.16, **reordered to position 4 in v0.25**
- ✅ Section 5 — Design Requirements (10 requirements in 3 families) — v0.21, **reordered to position 5 in v0.25**
- ✅ Section 6 — Semantic Abstractions (L0–L6 Semantic Layers) — v0.13, renamed v0.23, **reordered to position 6 in v0.25**
- ✅ Section 7 — CV Tasks (49 tasks across 7 families) — v0.22, family definitions added v0.24, **reordered to position 7 in v0.25**
- ✅ Section 8 — Logic Families — v0.13, **reordered to position 8 in v0.25**
- ✅ Section 9 — Boundary Definition — v0.17, **reordered to position 9 in v0.25**
- ✅ Section 9.1 — VI Application Domains (5 domains) — v0.21
- ✅ Section 10 — Core Relationships — v0.17
- ✅ Section 11 — Intelligence Mechanisms (17 mechanisms, 4 groups) — v0.13, **reordered to position 11 in v0.25**
- ✅ Section 11.1 — Biological Vision as a Benchmark (new subsection) — v0.20
- ✅ Table of Contents (preliminary page, before Section 1) — added v0.25
- ✅ Section 3 — VI Solution Stack trimmed to one level deep (3.1–3.5 only); sub-types 3.1.1–3.1.8 moved to reference document — v0.26
- ✅ Table of Contents — styled with "Contents" heading, blue rule, bold section titles + italic descriptions — v0.27
- ✅ TOC descriptions corrected: Section 2 Problem Types (Identify/Measure/Evaluate/Predict/Control) and Section 9 domains (Industrial & Manufacturing, Medical & Life Sciences, Autonomous Systems, Research & Scientific, Commercial & Consumer) — v0.28
- ✅ **VI Business Applications Reference v1.0** — Comprehensive companion document with 6-dimensional taxonomy: 5 Organization Types, 5 Organization Activities, ~50 Organizational Functions (matrix), 8 Deployment Environments, 6 Problem Types (adding Generate), and 30 Industry Verticals. Includes systems theory framing, org-type × activity matrix, and full vertical descriptions.
- ✅ **Major restructure — v0.29** — Section 5 completely rebuilt as "Deployment Environments & Design Requirements" (8 Deployment Environments + 15 Design Requirements in 5-5-5 System/Model/Commercial structure, with full definitions and 15×8 rating matrix). New Section 6 "Organisational Context" inserted (5 Org Types, 5 Org Activities, 12 Org Functions). Sections 6–11 renumbered to 7–12. New Section 13 "Industry Verticals" added (30 verticals, Subsea & Underwater split from Nuclear & Hazardous). Generate added as 6th Problem Type throughout (heading, definitions, cross-reference matrix). BAR updated to 30 verticals. All section/sub-section headings formatted to match document heading hierarchy.
- ✅ **Section 14 — VI System Lifecycle — v0.30** — New section added: intro paragraph, Source Frameworks reference table (20 frameworks across 4 groups: Complete Lifecycle, Iterative & Improvement, Discovery & Design, Specialist Practices), and Lifecycle Phases table (6 steps across 3 phases: Phase 1 — Discover + Envision; Phase 2 — Design + Implement; Phase 3 — Run + Evolve). Closing note on Evolve re-entry mechanism. TOC updated to include Section 14.
- ✅ **Section 15 — Standards & Compliance Landscape — v0.31** — Summary section added pointing to companion VI_Standards_Compliance_Reference_v1.0.xlsx spreadsheet.
- ✅ **Cross-document consistency remediation — v0.32** — Problem Type #2 standardised to "Measure (Calculate & Quantify)" throughout (was "Reconstruct" in some docs, "Measure" in others). TOC garbled text cleaned (Section 2 duplicate, Section 5 stale family names, Sections 7–11 shifted descriptions). Organisational Functions count corrected to 12. Solution Stack layer order standardised to Capture → Compute → Data → Intelligence → Interface. "Cognitive Layers" renamed to "Semantic Abstractions" throughout. All companion docs updated for consistency.

### Pending — Housekeeping

| Priority | Task | Notes |
|---|---|---|
| Medium | **Update COWORK_SETUP.md** | Needs update to v0.32 section map (15 sections), file inventory (add AI_Vision_in_Industry.docx, VI_Project_Roadmap.md, VI_Solution_Stack_Reference_v1.0.docx, BAR v1.1), and pending work sync. |

---

### Proposed New Sections — Ideas & Descriptions

All items below are candidates for new ontology sections. Grouped thematically. None are scheduled yet — the next session should prioritise and sequence these before implementation begins.

#### Business & Commercial Layer

These sections give the ontology a business-facing dimension and bridge the gap between technical capability and organisational adoption. They make the document useful to a broader audience including commercial leads, strategy teams, and enterprise buyers.

- ▢ **Business Applications** — A tier sitting above Problem Types that maps VI capabilities to real-world business functions: Quality Assurance, Process Monitoring, Security & Access Control, Inventory & Logistics, Predictive Maintenance, Customer Analytics, and so on. Creates a bridge between what VI technically does (Problem Types) and why organisations buy it (Value Levers), making the ontology accessible to business decision-makers as well as practitioners.

- ▢ **Value Levers** — The business outcomes VI delivers, structured as a taxonomy: Productivity (throughput, cycle time, labour efficiency), Cost Reduction (scrap/rework, downtime, inspection cost), Revenue Growth (new capabilities, quality differentiation, market access), and Risk Reduction (safety incidents, compliance failures, warranty exposure). Maps to Business Applications and provides the ROI vocabulary for scoping and justifying projects.

- ▢ **Business Investment Dimensions** — A structured framework for categorising VI investment: Capex (cameras, compute hardware, integration), Opex (data labelling, model maintenance, cloud inference, support contracts), implementation costs, and the build/buy/partner decision framework. Connects to Solution Delivery Models and gives the ontology a financial language that practitioners can use directly in business cases.

- ▢ **Industry Breakdown & End Users** — A taxonomy of who buys and deploys VI: industry verticals (Automotive, Electronics, Pharma/Med Device, Food & Beverage, Logistics, Retail, Agriculture, Infrastructure/Utilities, Security/Surveillance), buyer types within each vertical (OEM, System Integrator, End User/Enterprise, Research Institution), and the characteristic VI applications and constraints per vertical. Grounds the Boundary Definition section in real market structure and purchasing patterns.

#### Historical & Contextual

- ▢ **History of the Field** — A concise timeline of the field's intellectual evolution: early machine vision (1960s–1990s, rule-based systems, structured light, blob analysis), classical computer vision (1990s–2010s, feature engineering, SIFT/HOG/Haar, SVM), the deep learning inflection (AlexNet 2012, the ImageNet moment), the specialisation of the field into MV / CV / AIV as distinct disciplines, the foundation model era (CLIP, SAM, GPT-4V, 2020–present), and the emerging VI synthesis. Provides intellectual lineage and situates the ontology — and the field — in historical context.

#### Technical Foundations

These are structural omissions in the current ontology — dimensions any comprehensive domain treatment should cover.

- ▢ **Evaluation & Metrics** — A systematic framework for measuring VI system performance. Task-specific metrics: mAP and IoU for detection, pixel accuracy and Dice for segmentation, SSIM for reconstruction, FID for generation. Deployment metrics: latency, throughput, memory footprint. Robustness metrics: OOD performance, adversarial sensitivity, calibration. Business metrics: false-positive cost, SLA compliance, inspection coverage rate. Without this, the ontology defines what VI is but not how you know whether it is working.

- ▢ **Data Taxonomy** — A foundational classification of VI data. Annotation types: bounding box, polygon, instance mask, semantic mask, keypoint, depth map, caption, embedding vector. Dataset characteristics: class balance, long-tail distributions, domain coverage, temporal freshness, split strategy. Data quality dimensions: label noise, inter-annotator agreement, edge-case coverage. The synthetic vs. real vs. hybrid data spectrum and when each is appropriate. Every VI project's viability is determined primarily by its data — this dimension deserves a dedicated section.

- ▢ **Failure Modes** — A structured taxonomy of how VI systems fail: distribution shift (train/deploy domain gap, seasonal variation, process drift), sensor degradation (lens contamination, motion blur, lighting change, sensor aging), adversarial and edge-case inputs, occlusion and truncation, class imbalance and long-tail effects, annotation noise propagation, and model brittleness patterns. Knowing the failure vocabulary is as foundational as knowing the capability vocabulary, and is essential for any practitioner responsible for production systems.

- ▢ **Model Architecture Taxonomy** — Classification of VI model architectures by structural form, distinct from Logic Families (which classifies by learning paradigm) and CV Tasks (which classifies by output). Covers: encoder-decoder families, CNN backbone variants (ResNet, EfficientNet, ConvNeXt), Vision Transformer architectures (ViT, DeiT, DINO, Swin), detection head families (YOLO, DETR, Faster-RCNN, FCOS), generative architectures (GAN, diffusion, VAE), and multi-modal architectures (CLIP-style, LLaVA-style). Cross-references CV Tasks and Logic Families.

- ▢ **Calibration & Geometric Foundations** — The foundational physics and mathematics of image formation: photon collection and the primary noise sources (shot noise, read noise, dark current), the pinhole camera model, intrinsic parameters (focal length, principal point, skew), extrinsic parameters (rotation, translation), lens distortion models (radial, tangential), stereo geometry and epipolar constraints, projective transforms, and homography. These underpin the entire Capture Layer and are prerequisites for 3D reconstruction, depth estimation, and any multi-camera system.

- ▢ **Deployment Environment Taxonomy** — A structured classification of the contexts VI systems operate in, which shapes almost every design decision. Dimensions: environmental control (clean-room, factory floor, outdoor, fully unstructured), lighting regime (controlled structured illumination, ambient industrial, outdoor daylight, night/low-light, multi-spectral), motion regime (static scene, vibrating platform, high-speed subject), subject properties (rigid, deformable, transparent, specular, occluded), and processing regime (hard real-time, soft real-time, batch). Maps directly to Design Requirements and Capture Layer choices.

- ▢ **Feature & Representation Types** — The intermediate vocabulary between raw pixels and task outputs, currently implicit in the Semantic Abstraction layers. Traditional hand-crafted features (SIFT, HOG, LBP, Haar wavelets), learned convolutional feature maps and their spatial hierarchy, semantic embeddings and dense vector representations, geometric representations (point clouds, voxel grids, meshes, depth maps, surface normals), and multi-modal representations (vision-language joint embeddings). Bridges the theoretical Semantic Abstraction layers and the computational representations practitioners actually work with.

- ▢ **Temporal & Video Reasoning** — VI as applied to sequences rather than static images — a major gap given that a substantial share of real deployments are video-based. Covers: temporal modelling paradigms (frame-by-frame, recurrent/LSTM, attention-based transformers, optical flow), object tracking (single-object vs. multi-object, appearance vs. motion models, re-identification), action and activity recognition, anomaly detection in streams, state machine approaches to event detection, and event-based camera processing. Intersects CV Tasks, Semantic Abstractions, and Logic Families in specific ways that deserve explicit mapping.

- ▢ **Ethics, Bias & Fairness** — VI-specific ethical dimensions that are increasingly a prerequisite for enterprise adoption and regulatory compliance. Covers: demographic bias in face and person detection systems, privacy implications of persistent and covert sensing, consent frameworks and surveillance ethics, fairness metrics and audit approaches, dataset representation bias (who is in the training data and in what context), regulatory context (GDPR, EU AI Act, US state biometric data laws), and the practitioner's responsibility in system deployment.

- ✅ **VI System Lifecycle** — Added as Section 14 in v0.30. Six-step lifecycle (Discover → Envision → Design → Implement → Run → Evolve) across three phases, with a 20-framework source reference table and closing note on the cyclic Evolve re-entry mechanism.

- ✅ **Standards & Compliance Landscape** — Companion spreadsheet `VI_Standards_Compliance_Reference_v1.0.xlsx` created with 147 standards across 10 domain sheets. Summary Section 15 added to ontology in v0.31.

---

## 2 — VI Solution Stack Reference (`VI_Solution_Stack_Reference_v1.0.docx`)

Companion reference document containing full technical detail for each layer of the VI Solution Stack (Section 3 of the ontology). The ontology now references this document for deep sub-type breakdowns.

### Completed
- ✅ 3.1  Capture Layer — full content including 3.1.1–3.1.8 (moved from ontology v0.26) — v1.0
- ✅ 3.2–3.5 skeleton sections (heading + intro + summary table + placeholder note) — v1.0

### Pending — Reference Document Expansions

| Priority | Task | Notes |
|---|---|---|
| High | **Expand 3.2 — Compute Layer** | Cover: edge compute (Jetson family, Hailo, Coral), industrial PCs, FPGA, cloud inference, hybrid. Include comparison table. Match depth of 3.1. |
| High | **Expand 3.3 — Data Layer** | Cover: labeling pipelines, dataset management, synthetic data, data governance, teacher-student paradigm. |
| High | **Expand 3.4 — Intelligence Layer** | Cover: model architectures (CNN, ViT, hybrid), training paradigms (supervised, self-supervised, few-shot), foundation models, anomaly detection. Reference Section 11.1 biological vision where relevant. |
| High | **Expand 3.5 — Interface Layer** | Cover: PLC/SCADA integration protocols (EtherNet/IP, PROFINET, OPC-UA, MQTT), HMI, MES/ERP connectors, API patterns. |

---

## 3 — AI Vision in Industry Reference Document (`AI_Vision_in_Industry.docx`)

### Completed
- ✅ Section 1 — Why Industrial Cameras Dominate
- ✅ Section 2 — The Robustness Problem and Research Frontier
- ✅ Section 3 — Vision Foundation Models — State of Play
- ✅ Section 4 — The Teacher-Student Deployment Model
- ✅ Section 5 — Edge Deployment: Compute and Investment
- ✅ Section 6 — The Regulatory and Validation Reality
- ✅ Section 7 — Case Study: Roboflow
- ✅ Section 8 — Case Study: Overview.AI
- ✅ Section 9 — Case Study: Gather.AI
- ✅ Section 10 — Case Study: Pacefactory
- ✅ Section 11 — Outlook
- ✅ Appendix — 27 citations + further reading list

### Pending — Reference Document Expansions

| Priority | Task | Notes |
|---|---|---|
| Medium | **New document: Established Players Case Studies** | A separate companion document profiling Cognex (ViDi, In-Sight), Keyence, SICK, Basler, Teledyne DALSA, and similar established MV vendors. Structured consistently with the case studies in AI_Vision_in_Industry.docx. Designed to grow over time as new companies are added. |
| Low | **Add Cognex ViDi deep-dive to Established Players doc** | First entry in the companion document. Cover: ViDi Suite architecture (Classify, Locate, Analyze tools), GMP validation package, delivery model positioning, competitive response to AI-native vendors. |
| Low | **Refresh Section 9 (Gather.AI) when Copilot ships** | Their natural language interface is in development. Worth revisiting once publicly available. |

---

## 4 — Collateral Library (Practice Materials)

These items are carried forward from `COWORK_SETUP.md` pending work. All require validation against the current v0.32 ontology structure.

| Priority | File | Task |
|---|---|---|
| Medium | `VI_Assessment_Framework.docx` | Revalidate scoring rubric against current Semantic Abstractions (L0–L6), Problem Types, and Intelligence Mechanisms |
| Medium | `VI_Practice_Narrative.docx` | Update all taxonomy references to v0.32 section numbers and terminology |
| Medium | `VI_Practice_Roadmap.docx` | Confirm alignment with current project scope; reconcile with this file |
| Low | `VI_Client_Challenges.docx` | Validate challenge patterns against current 86-use-case library |
| Low | `VI_Trends_Narrative.docx` | Validate currency — parts likely pre-date foundation model developments covered in AI_Vision_in_Industry.docx |
| Low | `VI_Skillsets_Resourcing.docx` | Confirm role definitions map to current Foundation Taxonomy (MV/CV/AIV/AI/VI) |
| Low | `VI_SysML files (9)` | Validate block and layer names against current L0–L6 Semantic Abstraction model |
| Low | `VI_Collateral_Library` | ✅ Created as VI_Collateral_Library_v1.1.docx |

---

## 5 — Use Case Library

| Priority | Task | Notes |
|---|---|---|
| Medium | **Add Generate use cases** | Current library has no Generate Problem Type use cases — add synthetic data generation, super-resolution, Visual Twin rendering, etc. |
| Low | **Add use cases for foundation model / VFM applications** | Current library may underrepresent zero-shot, few-shot, and teacher-student pipeline use cases — review against the analysis in AI_Vision_in_Industry.docx |
| Low | **Add logistics / intralogistics use cases** | Gather.AI discussion surfaced this gap — warehouse inventory scanning, multi-data-point per frame inference, WMS digital twin are likely missing or underrepresented |
| Low | **Add behavioral analytics use cases** | Pacefactory discussion surfaced this gap — process compliance monitoring, cycle time analytics, safety compliance are distinct from product quality use cases |

---

## 6 — Model / Intelligence Type Breakdown

| Priority | Task | Notes |
|---|---|---|
| Medium | **Define VI model taxonomy (Task Types + Feature Types)** | Roboflow's model browser uses two axes: Task (Object Detection, Classification, Instance Segmentation, Semantic Segmentation, Keypoint Detection, Vision Language, OCR, Pose Estimation, Chart/Doc QA, Video Classification, Open Vocab OD, Multi-Label Classification, Region Proposal, Phrase Grounding, Referring Expression Segmentation, Zero Shot Segmentation) and Feature (Foundation Vision, Multimodal Vision, LLMs with Vision, Image Embedding, Real-Time Vision, Zero-shot Detection, Image Captioning, Image Similarity, Image Tagging, VQA). Map these to the ontology's existing Logic Families and Intelligence Mechanisms framework — or determine whether a new "Model Capability Taxonomy" section is warranted. |
| Low | **Cross-reference model taxonomy against use case library** | Once defined, tag use cases with relevant model types to make the library more useful for practitioners selecting architectures. |

---

## 7 — Notes for Next Sessions

- **Biological vision content** is now in ontology Section 11.1 (v0.20+). It was deliberately excluded from `AI_Vision_in_Industry.docx` (general audience document) and placed in the ontology instead, where the practitioner audience benefits from the deeper theoretical grounding.
- **CV Tasks section** (Section 8, v0.32) covers 49 tasks across 7 families organised by Semantic Abstraction depth. Generative tasks (Text-to-Image, Image-to-Image Translation, Unconditional Generation) are flagged with † as they do not map to existing Problem Types — the Model / Intelligence Type Breakdown (Section 6 roadmap item) may warrant adding a Generative Problem Type.
- **Established Players document** should be structured as a living reference — new vendor profiles added over time — rather than a finished monograph. Consider a consistent one- or two-page template per vendor.
- **COWORK_SETUP.md** needs a version bump to reflect the v0.32 ontology structure (15 sections) and the new files in the project folder.
- **Ontology Summary** (VI_Ontology_Summary_v0.32.docx) has been updated with terminology fixes but still needs a full structural refresh to add the Generate Problem Type row to its table layout and reflect all 15 sections.

---

*Updated: March 2026 — reflects ontology v0.32 (15 sections), VI_Solution_Stack_Reference_v1.0.docx, AI_Vision_in_Industry.docx (11 sections + appendix), VI Business Applications Reference v1.1 (30 verticals).*
