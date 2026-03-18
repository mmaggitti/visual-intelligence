# BPMN/CMMN/DMN Diagram Rendering Pipeline — Claude Code Prompt

Paste everything below into Claude Code as a single prompt.

---

## PROMPT START

I need you to build and execute a Node.js pipeline that converts 249 structured text descriptions of BPMN, CMMN, and DMN diagrams into rendered visual PDFs for a team training library.

### Project Overview

I have 83 scenario files, each containing three diagram descriptions in a custom shorthand notation: one [BPMN], one [CMMN], and one [DMN] block. The pipeline needs to:

1. **Parse** each shorthand text block into valid standard XML (BPMN 2.0, CMMN 1.1, DMN 1.3)
2. **Render** each XML into a high-quality image (SVG → PNG)
3. **Assemble** each scenario's three rendered diagrams + metadata into a single PDF page or document

The final output is **83 PDFs** (one per scenario), each containing the scenario header/context, intent description, and all three rendered diagrams (BPMN, CMMN, DMN) laid out cleanly.

---

### Input Format

My input files are text files (or a single large file with all 83 examples). Each example follows this exact structure:

```
6.A.7 Non-Profit (governance-heavy) — EX-OT-NPO-GOV

Context: OrgType=Non-Profit | Activity=Governance & Direction | Value=Compliance & Regulatory | Env=Research & Scientific | Vertical=Environmental Monitoring & Conservation
Intent: Approve restricted grant usage with auditable compliance logic + exception case.

  [BPMN]
  Pools/Lanes: Pool("Program":Lane Requester) --msg SpendRequest--->
  Pool("NPO":Lanes Grants, Compliance)
  Flow: MsgStart(SpendReceived)->UT(IntakeSpend)->ST(CheckDocs)
  [BoundaryError(MissingReceipt)->SendTask(RequestReceipt)--msg-->Requester->End(OnHold)]
    ->BRT(DMN DS_EX-OT-NPO-GOV)->XOR(requiresCase?) No->ST(ApproveSpend)->End(Approved)
      Yes->CaseTask(CASE_EX-OT-NPO-GOV)[BoundaryTimer(7d)->IntEscalation(ED)->UT(EDReview)]
        ->ST(RecordGrantLedger)->End(Closed)

  [CMMN]
  CaseFile: workItem(spend), grantTerms, triageOutcome
  Stages: Assess{HT(ComplianceReview), EL(Message:DonorClarification)}
  M1(AssessmentDone)
        Decide{HT(ApproveOrDeny), HT(NotifyProgram)} M2(OutcomeSent)
  Sentries: entry(ApproveOrDeny)=on(M1) if triageOutcome.requiresCase;
  exit(Decide)=on(M2)
  Discretionary: HT(AskDonor), PT(LegalConsult); Repetition: HT(RequestEvidence)#
  on DonorClarification

  [DMN]
  DT (F: Inputs=restrictedFlag, amountUSD, complianceImpact; Outputs=requiresCase,
  routeTeam, slaHours)
  Rules: 1) restrictedFlag=true -> (true,"Compliance",72)  2) amountUSD>25000 ->
  (true,"Grants",168)  3) complianceImpact="Low" -> (false,"Ops",48)  4) else ->
  (true,"Grants",72)
```

### Shorthand Notation Reference

Here's how to interpret the shorthand for each diagram type. The Claude API call should use this as its system prompt context.

**BPMN Shorthand:**
- `Pool("Name":Lane X, Y)` = Pool with named lanes
- `--msg Name-->` = Message flow between pools
- `MsgStart(name)` = Message start event
- `UT(name)` = User task
- `ST(name)` = Service task
- `SendTask(name)` = Send task
- `BRT(DMN ref)` = Business rule task (linked to a DMN decision)
- `XOR(condition?)` = Exclusive gateway with condition
- `AND` or `Para` = Parallel gateway
- `End(name)` = End event
- `[BoundaryError(...)->...]` = Boundary error event with handler flow
- `[BoundaryTimer(duration)->...]` = Boundary timer event
- `CaseTask(ref)` = Call activity to a CMMN case
- `IntEscalation(name)` = Intermediate escalation event
- `->` = Sequence flow
- `SubProcess{...}` = Embedded subprocess

**CMMN Shorthand:**
- `CaseFile: item1, item2` = Case file items
- `Stages: Name{tasks}` = Stage containing tasks
- `HT(name)` = Human task
- `PT(name)` = Process task
- `EL(type:name)` = Event listener
- `M1(name)` = Milestone
- `Sentries: entry(task)=on(milestone) if condition` = Entry/exit sentries
- `Discretionary: tasks` = Discretionary items (dashed border)
- `Repetition: task# on event` = Repeatable task

**DMN Shorthand:**
- `DT (HitPolicy: Inputs=...; Outputs=...)` = Decision table header
  - Hit policies: `F`=First, `U`=Unique, `A`=Any, `C+`=Collect Sum, `P`=Priority, `R`=Rule Order
- `Rules: 1) condition -> (outputs) 2) ...` = Decision rules
- `KS(name)` = Knowledge source
- `InputData(name)` = Input data node
- `Auth(name)` = Authority requirement

---

### Architecture

Build the project with this structure:

```
diagram-pipeline/
├── package.json
├── src/
│   ├── index.js              # Main orchestrator — reads inputs, runs pipeline
│   ├── parser.js             # Splits raw text into individual scenarios + blocks
│   ├── converter.js          # Calls Claude API to convert shorthand → XML
│   ├── renderer.js           # Headless bpmn-js/cmmn-js/dmn-js → PNG via Puppeteer
│   ├── assembler.js          # Combines PNGs + metadata into PDF
│   └── prompts/
│       ├── bpmn-system.txt   # System prompt for BPMN shorthand → BPMN 2.0 XML
│       ├── cmmn-system.txt   # System prompt for CMMN shorthand → CMMN 1.1 XML
│       └── dmn-system.txt    # System prompt for DMN shorthand → DMN 1.3 XML
├── input/                    # Place source text files here
├── output/
│   ├── xml/                  # Generated XML files (intermediate)
│   ├── png/                  # Rendered diagram images (intermediate)
│   └── pdf/                  # Final assembled PDFs
└── templates/
    └── render.html           # HTML template for Puppeteer rendering
```

### Dependencies

```json
{
  "dependencies": {
    "@anthropic-ai/sdk": "latest",
    "bpmn-js": "^17.0.0",
    "cmmn-js": "^0.20.0",
    "dmn-js": "^16.0.0",
    "puppeteer": "latest",
    "pdf-lib": "^1.17.1",
    "sharp": "latest",
    "glob": "^10.0.0"
  }
}
```

### Detailed Module Specs

#### 1. `parser.js` — Input Splitting

- Read one or more text files from `input/`
- Split into individual scenarios using the header pattern: a line starting with a number like `6.A.7` or `1.B.3` followed by a title and `— EX-` code
- For each scenario, extract:
  - `id`: the EX- code (e.g., `EX-OT-NPO-GOV`)
  - `title`: the human-readable title
  - `context`: the Context: line
  - `intent`: the Intent: line
  - `bpmn_shorthand`: everything inside [BPMN] block
  - `cmmn_shorthand`: everything inside [CMMN] block
  - `dmn_shorthand`: everything inside [DMN] block
- Return an array of scenario objects

#### 2. `converter.js` — Shorthand to XML via Claude API

For each shorthand block, call the Claude API (model: `claude-sonnet-4-20250514`) with:

- A **system prompt** specific to the diagram type (from `prompts/` directory) that contains:
  - The full shorthand notation reference (from above)
  - The target XML schema requirements (BPMN 2.0, CMMN 1.1, or DMN 1.3 namespace)
  - Explicit instruction to output ONLY valid XML, no markdown fences, no commentary
  - Layout hints: for BPMN, include `bpmndi:BPMNDiagram` elements with reasonable x/y coordinates so the renderer can lay out nodes without auto-layout. Space nodes ~200px apart horizontally, ~150px vertically for lanes. For DMN, generate a proper decision table structure. For CMMN, include `cmmndi:CMMNDiagram` layout info.

- A **user message** containing the raw shorthand text for that block

- **Important API settings**: temperature=0, max_tokens=4096

- Parse the response, validate it starts with `<?xml` or `<definitions`, and save to `output/xml/{id}_{type}.xml`

- Implement retry logic (up to 3 attempts) for invalid XML responses

- Implement rate limiting: max 5 concurrent API calls, with 200ms delay between batches

#### 3. `renderer.js` — XML to PNG via Headless Browser

Use Puppeteer to render each XML file:

- Create an HTML template that loads the appropriate bpmn.io viewer library
- For **BPMN**: load bpmn-js, import the XML, call `viewer.importXML(xml)`, then `viewer.saveSVG()` → convert SVG to PNG via sharp
- For **CMMN**: same approach with cmmn-js
- For **DMN**: use dmn-js, which renders decision tables as HTML tables — screenshot the rendered element
- Target resolution: 300 DPI equivalent (2400px wide for landscape diagrams)
- Save to `output/png/{id}_bpmn.png`, `output/png/{id}_cmmn.png`, `output/png/{id}_dmn.png`
- Keep a single browser instance open across all renders for performance, but create fresh pages

#### 4. `assembler.js` — PNG + Metadata to PDF

Use pdf-lib to build each scenario PDF:

- **Page 1 layout** (Letter size, landscape 11"×8.5"):
  - Top bar: scenario ID and title (bold, 18pt)
  - Context line (10pt, gray)
  - Intent line (11pt, italic)
  - Horizontal rule
  - Three panels arranged in a row or 2+1 grid depending on diagram sizes:
    - BPMN diagram (largest, typically wider) — label "BPMN Process Flow"
    - CMMN diagram — label "CMMN Case Model"
    - DMN diagram — label "DMN Decision Table"
  - If diagrams don't fit on one page, use two pages (BPMN on page 1, CMMN+DMN on page 2)
  - Footer: page number, "Training Reference Library" watermark

- Save to `output/pdf/{id}.pdf`

- After all individual PDFs are created, also generate a single **combined PDF** (`output/pdf/_COMPLETE_LIBRARY.pdf`) that merges all 83 scenario PDFs in order, with a cover page and table of contents.

#### 5. `index.js` — Orchestrator

```
1. Parse all input files → array of 83 scenarios
2. Log: "Found {n} scenarios. Starting conversion..."
3. For each scenario, convert 3 shorthand blocks → 3 XML files (with concurrency control)
4. Log progress: "Converted {n}/83 scenarios to XML"
5. Launch Puppeteer browser instance
6. For each XML file, render → PNG
7. Log progress: "Rendered {n}/249 diagrams"
8. Close browser
9. For each scenario, assemble PNG + metadata → PDF
10. Merge all PDFs into combined library
11. Log: "Complete. Output in output/pdf/"
```

### Error Handling

- If Claude API returns invalid XML after 3 retries, log the error and skip that diagram (render a placeholder "Diagram generation failed" image instead)
- If a bpmn.io renderer fails on valid-looking XML, log the specific XML and error for manual review
- Create an `output/errors.log` with all failures and their scenario IDs
- At the end, print a summary: "83 scenarios processed. {n} succeeded fully, {m} had partial failures. See errors.log"

### Before You Start

1. I will provide my Anthropic API key via environment variable `ANTHROPIC_API_KEY`
2. Start by building and testing the full pipeline on a **single example first** — use the Non-Profit example (EX-OT-NPO-GOV) shown above as the test case
3. Show me the rendered test output before scaling to all 83
4. After the test succeeds, I'll paste in all 83 scenarios and we'll run the full batch

Please start by scaffolding the project, installing dependencies, and implementing the pipeline. Run the single test example end-to-end and show me the result.
