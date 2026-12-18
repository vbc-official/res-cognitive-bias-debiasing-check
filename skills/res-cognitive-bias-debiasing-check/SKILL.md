---
name: res-cognitive-bias-debiasing-check
description: >-
  Use when: Reviewing a major investment memo, hiring decision, M&A thesis, or product pivot before final approval. Runs a structured cognitive-bias audit on memos, investment cases, and strategic decisions to detect confirmation bias, sunk-cost fallacy, anchoring, availability bias, and groupthink. Produces: Structured 6-bias audit scorecard (Confirmation, Sunk-Cost, Anchoring, Availability, Planning Fallacy, Groupthink). | Kích hoạt khi cần: Kiểm toán quyết định lớn trước thiên kiến xác nhận, chi phí chìm và neo tâm lý - Thực hiện rà soát thiên kiến nhận thức trên bản ghi nhớ, hồ sơ đầu tư và quyết định chiến lược để phát hiện confirmation bias, sunk-cost fallacy, anchoring và tư duy bầy đàn..
---

# Auditing Major Decisions Against Confirmation, Sunk-Cost, and Anchoring Biases (Kiểm toán quyết định lớn trước thiên kiến xác nhận, chi phí chìm và neo tâm lý)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** Research, Learning & Critical Thinking | **Repository:** `vbc-official/res-cognitive-bias-debiasing-check`
> **VI Summary:** Thực hiện rà soát thiên kiến nhận thức trên bản ghi nhớ, hồ sơ đầu tư và quyết định chiến lược để phát hiện confirmation bias, sunk-cost fallacy, anchoring và tư duy bầy đàn.

## 1. When to Use / Khi nào kích hoạt
- Reviewing a major investment memo, hiring decision, M&A thesis, or product pivot before final approval.
- When a team has already spent significant time or money on a struggling initiative and wants to double down.
- When a forecast or valuation feels suspiciously anchored to an arbitrary initial number.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Process Over Introspection: Simply asking 'am I biased?' fails; use structural debiasing protocols (blinded baselines, disconfirming evidence, clean-slate tests).
- Forward-Looking Capital Allocation: Past unrecoverable costs are irrelevant to future marginal returns.
- Red-Team Mandate: Actively hunt for disconfirming evidence and alternative explanations with equal rigor.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Decision Memo or Proposal** | The argument, forecast, or plan being evaluated. |
| **Historical Context** | Prior spend, time invested, initial anchors, and who champions the proposal. |
| **Evidence Cited** | Data points, anecdotes, or benchmarks used to justify the recommendation. |
| **Alternatives Considered** | Other options evaluated (or omitted) alongside the favored choice. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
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

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- Clean-Slate Rule: Any justification containing 'we have already spent/built too much to stop now' is an automatic Sunk-Cost Fallacy flag.
- Reference-Class Override: If a project timeline is >25% more optimistic than the team's last 3 comparable projects without structural justification, flag Planning Fallacy.
- Disconfirmation Quota: A high-stakes memo must include at least 2 strong arguments or data points against its own recommendation.

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Labeling every disagreement as 'confirmation bias' without pointing to specific omitted evidence.
- [!] Using bias checklists as a weapon in office politics rather than an objective decision hygiene tool.
- [!] Ignoring institutional incentives (e.g., empire building, career risk) that masquerade as cognitive bias.

### Verification Checklist
- [ ] Structured 6-bias audit scorecard (Confirmation, Sunk-Cost, Anchoring, Availability, Planning Fallacy, Groupthink).
- [ ] Specific evidence quotes or gaps flagged in the reviewed proposal.
- [ ] Clean-slate and reference-class recalibration notes.
- [ ] Concrete debiasing actions required before decision sign-off.
