# Crafting Clear Seed and Series A Investor Pitch Decks (Xây dựng bộ Pitch Deck gọi vốn vòng Seed và Series A sắc bén)

> **Category / Danh mục:** Startup, SaaS & Business Finance | **Repository:** `vbc-official/str-seed-series-a-pitch-deck` | **License:** MIT

- **EN:** Structures persuasive, evidence-backed 10-to-15-slide Seed and Series A pitch decks that communicate problem urgency, traction proof, market math, and capital milestones.
- **VI:** **Xây dựng bộ Pitch Deck gọi vốn vòng Seed và Series A sắc bén** - Cấu trúc bộ slide gọi vốn 10-15 trang giàu bằng chứng cho vòng Seed và Series A, truyền tải rõ tính cấp thiết của vấn đề, lực kéo thị trường, quy mô cơ hội và các mốc sử dụng vốn.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Crafting Clear Seed and Series A Investor Pitch Decks** (**Xây dựng bộ Pitch Deck gọi vốn vòng Seed và Series A sắc bén**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Preparing for an institutional Seed or Series A fundraise or accelerator demo day.
- Overhauling a dense, jargon-heavy deck that fails to earn first-round investor meetings.
- Aligning founders on the core equity story, raise size, and 18-to-24-month milestone plan.

**Sample Prompts (EN / VI):**
- *"Use `str-seed-series-a-pitch-deck` to execute Crafting Clear Seed and Series A Investor Pitch Decks for my current project."*
- *"Áp dụng skill `str-seed-series-a-pitch-deck` (Xây dựng bộ Pitch Deck gọi vốn vòng Seed và Series A sắc bén) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Crafting Clear Seed and Series A Investor Pitch Decks."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Every slide title must state the takeaway claim rather than a generic label like 'Market' or 'Team'.
- Lead with undeniable proof of traction, retention, or customer insight rather than future projections.
- Use bottoms-up TAM/SAM/SOM math grounded in target customer count and realistic ACV.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Stage & Raise Target** | Round stage (Pre-Seed, Seed, Series A), target raise amount, and 18-24 month milestones. |
| **Traction & Cohort Metrics** | ARR/MRR growth, NRR, retention curves, pilot conversions, or waitlist velocity. |
| **Market & ICP Sizing** | Count of target buyers in core geography and validated annual contract value. |
| **Team & Moat Evidence** | Founder-market fit credentials, technical edge, distribution advantage, or IP. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Stage & Raise Target": "<Round stage (Pre-Seed, Seed, Series A), target r>",
  "Traction & Cohort Metrics": "<ARR/MRR growth, NRR, retention curves, pilot con>",
  "Market & ICP Sizing": "<Count of target buyers in core geography and val>",
  "Team & Moat Evidence": "<Founder-market fit credentials, technical edge, >"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Define the Narrative Arc and Stage Fit
  - Tailor emphasis by stage: Pre-Seed/Seed focuses on insight, team, and early pull; Series A focuses on repeatable GTM and unit economics.
  - Write a 12-sentence outline where each sentence becomes the headline of one slide.

### Step 2: Draft Core Problem, Solution, and Why Now
  - Quantify the cost of the status quo for the buyer using concrete time, money, or risk numbers.
  - Show the product workflow in 1-2 clean visuals and explain the structural shift making this possible now.

### Step 3: Present Traction and Bottoms-Up Market Math
  - Display clean charts of revenue growth, cohort retention, or engagement alongside key unit economics.
  - Calculate SOM/SAM/TAM from Target Accounts * ACV rather than citing generic third-party analyst reports.

### Step 4: Articulate GTM, Moat, and Competition
  - Show how customers are acquired today (channel, CAC, payback) and how that scales over the next 18 months.
  - Position competitors honestly on axes that matter to buyers rather than a rigged all-checkmarks matrix.

### Step 5: Finalize the Ask, Use of Funds, and Appendix
  - State the exact raise amount, runway duration, and 3-4 measurable milestones the capital unlocks for the next round.
  - Move dense financial tables, detailed org charts, and deep product specs into an appendix.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Target 10-14 core slides for live pitching and < 35 words per slide for rapid partner skimming.
- Bottoms-Up TAM = Total Qualified Target Accounts * Realistic Annual Contract Value (ACV).
- Raise Size = (Planned 18-24 Month Net Burn) * 1.20 Contingency Buffer.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Writing generic slide headers ('The Problem', 'Competition') instead of insight-driven headlines.
- [!] Using a 2x2 competitor chart with your logo alone in the top-right corner and no credible differentiation.
- [!] Asking for capital without tying it to concrete Series A/B graduation milestones.

### Verification Checklist
- [ ] 12-to-14-slide narrative outline with takeaway headlines
- [ ] Slide-by-slide copy and visual chart specification
- [ ] Bottoms-up TAM/SAM/SOM calculation worksheet
- [ ] Fundraising appendix covering unit economics, cohort retention, and use of funds

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/str-seed-series-a-pitch-deck.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\str-seed-series-a-pitch-deck` (Windows) or `~/.gemini/config/plugins/str-seed-series-a-pitch-deck` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/str-seed-series-a-pitch-deck/` into `.agents/skills/str-seed-series-a-pitch-deck` or `.claude/skills/str-seed-series-a-pitch-deck`.

### Repository Layout / Cấu trúc tệp
```text
str-seed-series-a-pitch-deck/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/str-seed-series-a-pitch-deck/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
