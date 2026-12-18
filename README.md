# Auditing Major Decisions Against Confirmation, Sunk-Cost, and Anchoring Biases (Kiểm toán quyết định lớn trước thiên kiến xác nhận, chi phí chìm và neo tâm lý)

> **Category / Danh mục:** Research, Learning & Critical Thinking | **Repository:** `vbc-official/res-cognitive-bias-debiasing-check` | **License:** MIT

- **EN:** Runs a structured cognitive-bias audit on memos, investment cases, and strategic decisions to detect confirmation bias, sunk-cost fallacy, anchoring, availability bias, and groupthink.
- **VI:** **Kiểm toán quyết định lớn trước thiên kiến xác nhận, chi phí chìm và neo tâm lý** - Thực hiện rà soát thiên kiến nhận thức trên bản ghi nhớ, hồ sơ đầu tư và quyết định chiến lược để phát hiện confirmation bias, sunk-cost fallacy, anchoring và tư duy bầy đàn.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Auditing Major Decisions Against Confirmation, Sunk-Cost, and Anchoring Biases** (**Kiểm toán quyết định lớn trước thiên kiến xác nhận, chi phí chìm và neo tâm lý**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Reviewing a major investment memo, hiring decision, M&A thesis, or product pivot before final approval.
- When a team has already spent significant time or money on a struggling initiative and wants to double down.
- When a forecast or valuation feels suspiciously anchored to an arbitrary initial number.

**Sample Prompts (EN / VI):**
- *"Use `res-cognitive-bias-debiasing-check` to execute Auditing Major Decisions Against Confirmation, Sunk-Cost, and Anchoring Biases for my current project."*
- *"Áp dụng skill `res-cognitive-bias-debiasing-check` (Kiểm toán quyết định lớn trước thiên kiến xác nhận, chi phí chìm và neo tâm lý) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Auditing Major Decisions Against Confirmation, Sunk-Cost, and Anchoring Biases."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Process Over Introspection: Simply asking 'am I biased?' fails; use structural debiasing protocols (blinded baselines, disconfirming evidence, clean-slate tests).
- Forward-Looking Capital Allocation: Past unrecoverable costs are irrelevant to future marginal returns.
- Red-Team Mandate: Actively hunt for disconfirming evidence and alternative explanations with equal rigor.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Decision Memo or Proposal** | The argument, forecast, or plan being evaluated. |
| **Historical Context** | Prior spend, time invested, initial anchors, and who champions the proposal. |
| **Evidence Cited** | Data points, anecdotes, or benchmarks used to justify the recommendation. |
| **Alternatives Considered** | Other options evaluated (or omitted) alongside the favored choice. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Decision Memo or Proposal": "<The argument, forecast, or plan being evaluated.>",
  "Historical Context": "<Prior spend, time invested, initial anchors, and>",
  "Evidence Cited": "<Data points, anecdotes, or benchmarks used to ju>",
  "Alternatives Considered": "<Other options evaluated (or omitted) alongside t>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Audit for Confirmation and Selection Bias
  - Check whether the memo cites only supporting anecdotes while ignoring null results or churned/lost-deal data.
  - List the top 3 pieces of disconfirming evidence that were omitted or downplayed.

### Step 2: Run the Sunk-Cost Clean-Slate Test
  - Strip out all references to prior spend, effort, or legacy commitments.
  - Ask: 'If we were starting fresh today with $0 invested, would we allocate new capital to this exact path?'

### Step 3: Check Anchoring, Framing, and Availability
  - Trace where key numbers (price, timeline, target) originated to detect arbitrary initial anchors.
  - Test whether recent vivid events (availability bias) are distorting base-rate probabilities, and reframe options in reverse (e.g., loss vs. gain).

### Step 4: Evaluate Groupthink and Planning Fallacy
  - Check if timelines and budgets rely on best-case 'inside view' estimates rather than historical reference-class actuals.
  - Verify whether dissenting views were documented and addressed.

### Step 5: Issue Debiasing Recommendations
  - Assign a Bias Risk Rating across key categories with specific textual evidence from the memo.
  - Provide concrete debiasing actions (e.g., reference-class forecast, blinded review, explicit kill criteria).

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Clean-Slate Rule: Any justification containing 'we have already spent/built too much to stop now' is an automatic Sunk-Cost Fallacy flag.
- Reference-Class Override: If a project timeline is >25% more optimistic than the team's last 3 comparable projects without structural justification, flag Planning Fallacy.
- Disconfirmation Quota: A high-stakes memo must include at least 2 strong arguments or data points against its own recommendation.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Labeling every disagreement as 'confirmation bias' without pointing to specific omitted evidence.
- [!] Using bias checklists as a weapon in office politics rather than an objective decision hygiene tool.
- [!] Ignoring institutional incentives (e.g., empire building, career risk) that masquerade as cognitive bias.

### Verification Checklist
- [ ] Structured 6-bias audit scorecard (Confirmation, Sunk-Cost, Anchoring, Availability, Planning Fallacy, Groupthink).
- [ ] Specific evidence quotes or gaps flagged in the reviewed proposal.
- [ ] Clean-slate and reference-class recalibration notes.
- [ ] Concrete debiasing actions required before decision sign-off.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/res-cognitive-bias-debiasing-check.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\res-cognitive-bias-debiasing-check` (Windows) or `~/.gemini/config/plugins/res-cognitive-bias-debiasing-check` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/res-cognitive-bias-debiasing-check/` into `.agents/skills/res-cognitive-bias-debiasing-check` or `.claude/skills/res-cognitive-bias-debiasing-check`.

### Repository Layout / Cấu trúc tệp
```text
res-cognitive-bias-debiasing-check/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/res-cognitive-bias-debiasing-check/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
