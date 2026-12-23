---
name: ai-newsroom-publisher
description: >-
  Use this skill to research daily AI news—focusing on agentic AI, useful AI
  tools, and verified AI tool offers or free tiers—draft a Jekyll blog post in
  _posts/, and present a short summary for user approval before committing and
  pushing to GitHub.
---

# AI Newsroom Publisher

Run this workflow when asked to generate daily AI news or when triggered by the
daily newsroom schedule.

## 1. Research Priority Topics (Last 24 Hours, or up to 7 Days if Needed)

Use web search to find high-signal developments from primary sources (official
company blogs, GitHub releases, documentation, and reputable tech outlets):

1. **Agentic AI:** New agent frameworks, coding agents, orchestration tools,
   MCP/tool-use protocols, and autonomous workflow releases.
2. **Useful AI Tools:** Practical developer utilities, CLI/IDE assistants,
   open-source models, productivity tools, and workflow software.
3. **Verified AI Tool Offers & Free Tiers:** Legitimate free tiers, API
   credits, student/startup programs, or promotional offers from AI tools.
   - Verify active dates, eligibility, and exact terms from official pages.
   - Never include expired promos, unverified coupons, or exaggerated claims.

## 2. Select & Draft the Jekyll Article

Pick the single highest-value story (or a focused roundup if multiple offers/tools
belong together) and write a publication-ready Markdown file at:

`_posts/YYYY-MM-DD-<url-slug>.md`

### Required Front Matter

```yaml
---
layout: post
title: "SEO-Optimized Headline (50-60 chars ideal)"
description: "Compelling 140-160 character meta description."
date: YYYY-MM-DD
categories: [Primary Category, Secondary Category]
tags: [Tag1, Tag2, Tag3, Tag4]
author: Hafiz Haseeb
---
```

### Required Article Structure

- **Opening:** Lead directly with what happened and why it matters.
- **Quick Summary:** 3-5 concise bullet points.
- **What Happened?:** Verified facts, release details, and primary sources.
- **Important Details:** Specs, pricing/offer terms, eligibility, or comparison table.
- **Why Does It Matter?:** Practical impact for developers, builders, and users.
- **Limitations & Concerns:** Real caveats, constraints, or unknowns.
- **What's Next?:** Concrete upcoming milestones to watch.
- **Sources & References:** Direct links to primary announcements and docs.

## 3. Verify & Notify User (Do Not Push Yet)

1. Confirm the file exists in `_posts/`, has valid YAML front matter, and uses
   no broken relative links.
2. **Do not commit or push automatically.**
3. Send the user a concise summary in the conversation AND send a Telegram
   notification (if `TELEGRAM_BOT_TOKEN` and `TELEGRAM_CHAT_ID` are set) using:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .agents/skills/ai-newsroom-publisher/scripts/send_telegram.ps1 -Message "<short summary>"
   ```
   Include in the summary:
   - The draft file path (`_posts/YYYY-MM-DD-<slug>.md`)
   - Headline and target topic (Agentic AI / Tool / Offer)
   - 3-4 bullet summary of the key facts and verified sources
   - A prompt asking the user to review and reply when ready to finalize and
     push to `origin main`.

## 4. Finalize & Push (Only After User Approval)

Once the user approves the draft (or requests edits):

1. Apply any requested revisions.
2. Stage, commit on `main`, and push to `origin main`:
   ```powershell
   git add _posts/YYYY-MM-DD-<slug>.md
   git commit -m "Publish: <short article title>"
   git push origin main
   ```
3. Confirm the live URL pattern: `https://blogs.hafizhaseeb.me/YYYY/MM/DD/<slug>/`.
