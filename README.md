# Designing Self-Serve Product-Led Growth (PLG) Viral and Content Loops (Thiết kế vòng lặp tăng trưởng tự phục vụ lấy sản phẩm làm trọng tâm (PLG))

> **Category / Danh mục:** Growth, Paid Ads & CRO | **Repository:** `vbc-official/gro-plg-product-led-growth-loops` | **License:** MIT

- **EN:** Architects self-serve Product-Led Growth (PLG) loops - including viral collaboration, powered-by badges, and user-generated content loops - that compound organic acquisition.
- **VI:** **Thiết kế vòng lặp tăng trưởng tự phục vụ lấy sản phẩm làm trọng tâm (PLG)** - Kiến tạo các vòng lặp Product-Led Growth (PLG) tự vận hành - gồm cộng tác lan truyền, huy hiệu thương hiệu và nội dung do người dùng tạo - giúp tăng trưởng tự nhiên theo cấp số nhân.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Designing Self-Serve Product-Led Growth (PLG) Viral and Content Loops** (**Thiết kế vòng lặp tăng trưởng tự phục vụ lấy sản phẩm làm trọng tâm (PLG)**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Paid CAC is rising faster than LTV, requiring a compounding organic acquisition engine.
- A SaaS or consumer product has multiplayer, shareable, or publishable outputs that non-users could see.
- Transitioning from a sales-led funnel to a self-serve freemium or free-trial motion.

**Sample Prompts (EN / VI):**
- *"Use `gro-plg-product-led-growth-loops` to execute Designing Self-Serve Product-Led Growth (PLG) Viral and Content Loops for my current project."*
- *"Áp dụng skill `gro-plg-product-led-growth-loops` (Thiết kế vòng lặp tăng trưởng tự phục vụ lấy sản phẩm làm trọng tâm (PLG)) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Designing Self-Serve Product-Led Growth (PLG) Viral and Content Loops."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- A growth loop compounds output back into input; a linear funnel only leaks.
- Embed sharing and invitations into the natural workflow rather than bolting on a generic referral popup.
- Remove friction between clicking a shared artifact and experiencing core product value.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Core Product Workflow** | Step-by-step map of how a user creates, collaborates on, or exports value inside the product. |
| **Current Organic & Invite Metrics** | Percentage of signups from invites, shared links, or 'Powered by' embeds, plus viral cycle time. |
| **Target Persona & Use Case** | Whether users collaborate internally (team), externally (clients/vendors), or publish publicly. |
| **Onboarding & Activation Rate** | Percentage of invited or organic recipients who complete signup and reach the Aha-Moment. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Core Product Workflow": "<Step-by-step map of how a user creates, collabor>",
  "Current Organic & Invite Metrics": "<Percentage of signups from invites, shared links>",
  "Target Persona & Use Case": "<Whether users collaborate internally (team), ext>",
  "Onboarding & Activation Rate": "<Percentage of invited or organic recipients who >"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Identify Natural Loop Mechanics
  - Audit product touchpoints for Viral Loops (team invites, client approvals), Content Loops (public templates, SEO pages), or Badge Loops (embeddable widgets).
  - Select the loop type that aligns with what users already want to share to get their job done.

### Step 2: Map Every Step of the Loop
  - Diagram the full cycle: New User -> Core Action -> Share/Publish Output -> External Viewer Sees Value -> Viewer Signs Up -> New User.
  - Measure conversion rate and cycle time at each link in the loop.

### Step 3: Design the Recipient Experience
  - Ensure shared links, embeds, or templates deliver immediate read/preview value without forcing an immediate signup wall.
  - Place contextual, low-friction CTAs (e.g., 'Duplicate this template', 'Comment on this doc') at peak intent.

### Step 4: Optimize Loop Velocity and Viral Factor
  - Increase the % of activated users who share/invite (e.g., default-open sharing, 1-click guest collaboration).
  - Shorten viral cycle time by triggering collaboration prompts right after the user's Aha-Moment.

### Step 5: Instrument Loop Telemetry
  - Track K-factor (invites sent x invite conversion rate) and loop-driven new signups by cohort.
  - Monitor spam/abuse signals to ensure growth loops do not degrade recipient trust.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Viral Factor (K) = (Average Invites or Shares per User) x (Recipient Signup Conversion Rate).
- Even a sub-viral loop (K = 0.25-0.50) acts as a powerful CAC multiplier: Effective Multiplier = 1 / (1 - K).
- Every loop step must have a clearly instrumented event: Loop_Exposed -> Loop_Triggered -> Loop_Converted.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Forcing recipients to create an account just to view a shared file, killing conversion.
- [!] Adding intrusive 'Powered by' watermarks on paid enterprise tiers instead of free/starter tiers.
- [!] Optimizing for spammy contact-list imports that hurt brand reputation and deliverability.

### Verification Checklist
- [ ] Diagrammed PLG loop architecture showing inputs, actions, outputs, and reinvestment.
- [ ] Recipient landing experience wireframe and contextual CTA specs.
- [ ] K-factor and CAC-multiplier baseline model.
- [ ] Tracking plan covering loop exposure, sharing rate, and recipient conversion.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/gro-plg-product-led-growth-loops.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\gro-plg-product-led-growth-loops` (Windows) or `~/.gemini/config/plugins/gro-plg-product-led-growth-loops` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/gro-plg-product-led-growth-loops/` into `.agents/skills/gro-plg-product-led-growth-loops` or `.claude/skills/gro-plg-product-led-growth-loops`.

### Repository Layout / Cấu trúc tệp
```text
gro-plg-product-led-growth-loops/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/gro-plg-product-led-growth-loops/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
