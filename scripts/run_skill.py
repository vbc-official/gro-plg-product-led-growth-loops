#!/usr/bin/env python3
"""Python runner and input validator for gro-plg-product-led-growth-loops."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "335",
  "slug": "gro-plg-product-led-growth-loops",
  "title": "Designing Self-Serve Product-Led Growth (PLG) Viral and Content Loops",
  "description": "Architects self-serve Product-Led Growth (PLG) loops - including viral collaboration, powered-by badges, and user-generated content loops - that compound organic acquisition.",
  "category": "Growth, Paid Ads & CRO",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Core Product Workflow",
      "detail": "Step-by-step map of how a user creates, collaborates on, or exports value inside the product."
    },
    {
      "field": "Current Organic & Invite Metrics",
      "detail": "Percentage of signups from invites, shared links, or 'Powered by' embeds, plus viral cycle time."
    },
    {
      "field": "Target Persona & Use Case",
      "detail": "Whether users collaborate internally (team), externally (clients/vendors), or publish publicly."
    },
    {
      "field": "Onboarding & Activation Rate",
      "detail": "Percentage of invited or organic recipients who complete signup and reach the Aha-Moment."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Identify Natural Loop Mechanics",
      "actions": [
        "Audit product touchpoints for Viral Loops (team invites, client approvals), Content Loops (public templates, SEO pages), or Badge Loops (embeddable widgets).",
        "Select the loop type that aligns with what users already want to share to get their job done."
      ]
    },
    {
      "stepTitle": "Map Every Step of the Loop",
      "actions": [
        "Diagram the full cycle: New User -> Core Action -> Share/Publish Output -> External Viewer Sees Value -> Viewer Signs Up -> New User.",
        "Measure conversion rate and cycle time at each link in the loop."
      ]
    },
    {
      "stepTitle": "Design the Recipient Experience",
      "actions": [
        "Ensure shared links, embeds, or templates deliver immediate read/preview value without forcing an immediate signup wall.",
        "Place contextual, low-friction CTAs (e.g., 'Duplicate this template', 'Comment on this doc') at peak intent."
      ]
    },
    {
      "stepTitle": "Optimize Loop Velocity and Viral Factor",
      "actions": [
        "Increase the % of activated users who share/invite (e.g., default-open sharing, 1-click guest collaboration).",
        "Shorten viral cycle time by triggering collaboration prompts right after the user's Aha-Moment."
      ]
    },
    {
      "stepTitle": "Instrument Loop Telemetry",
      "actions": [
        "Track K-factor (invites sent x invite conversion rate) and loop-driven new signups by cohort.",
        "Monitor spam/abuse signals to ensure growth loops do not degrade recipient trust."
      ]
    }
  ],
  "rules": [
    "Viral Factor (K) = (Average Invites or Shares per User) x (Recipient Signup Conversion Rate).",
    "Even a sub-viral loop (K = 0.25-0.50) acts as a powerful CAC multiplier: Effective Multiplier = 1 / (1 - K).",
    "Every loop step must have a clearly instrumented event: Loop_Exposed -> Loop_Triggered -> Loop_Converted."
  ],
  "pitfalls": [
    "Forcing recipients to create an account just to view a shared file, killing conversion.",
    "Adding intrusive 'Powered by' watermarks on paid enterprise tiers instead of free/starter tiers.",
    "Optimizing for spammy contact-list imports that hurt brand reputation and deliverability."
  ],
  "checklist": [
    "Diagrammed PLG loop architecture showing inputs, actions, outputs, and reinvestment.",
    "Recipient landing experience wireframe and contextual CTA specs.",
    "K-factor and CAC-multiplier baseline model.",
    "Tracking plan covering loop exposure, sharing rate, and recipient conversion."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
