## Sapo — Zalo OA Integration Digest

### Features found
- `Sapo connects Zalo (personal) and Zalo OA into "Chat OmniAI," unified social inbox alongside Facebook/Shopee/Instagram etc.` — source: help.sapo.vn/ket-noi-zalo-va-zalo-oa-voi-sapo, undated, accessed: 2026-11-05, confidence: medium (thin fetch)
- `Chat OmniAI↔Zalo setup: manual QR-code scan via Zalo app to authorize, then activate.` — source: WebSearch summary of same help.sapo.vn page, undated, accessed: 2026-11-05, confidence: medium
- `Chat OmniAI has an AI chatbot ("Chatbot AI bám đuổi khách hàng") that auto-follows-up silent chat customers (Zalo included) to raise conversion; configurable scripts ("kịch bản").` — source: sapo.vn/cap-nhat-tinh-nang/ChatbotAI-bam-duoi-khach-hang + help.sapo.vn "Thêm mới kịch bản Chatbot AI", undated, accessed: 2026-11-05, confidence: medium (snippet-level)
- `Chat OmniAI "find and add Zalo friends by phone number" — search/chat customers by phone without opening Zalo app.` — source: sapo.vn/cap-nhat-tinh-nang/tim-kiem-va-them-ban-be-zalo-tren-chat-omniai, undated, accessed: 2026-11-05, confidence: medium
- `Chat OmniAI interaction/overview reports cover a sales funnel across connected channels incl. Zalo.` — source: help.sapo.vn, undated, accessed: 2026-11-05, confidence: low (snippet-level)
- `Sapo FnB integrates with Zalo OA for online ordering + loyalty member registration via custom OA menu buttons ("orderonline"/"membership" query strings); membership button auto-creates customer profile, displays tier/points back on OA.` — source: help.sapo.vn/sapo-fnb-ban-online-zalo-official-account, undated, accessed: 2026-11-05, confidence: high (detailed first-party doc)
- `Sapo FnB↔Zalo OA flow is largely trigger-based one-way (Zalo action → new customer record in Sapo FnB), not bidirectional catalog/inventory sync; requires active FNB_PRO plan + online-sales channel initialized.` — source: same as above, confidence: high
- `Sapo integrates Zalo ZNS via a third-party connector app (eSMS) from Sapo's marketplace, rather than a fully native gateway.` — source: esms.vn help doc, undated, accessed: 2026-11-05, confidence: medium (third-party source)
- `Sapo Hub (remarketing module) sends ZNS to re-engage past customers: segment by demographic/tier/recency; templates for tier notices, birthday+offer, campaign announcements, voucher delivery. Requires Zalo OA + eSMS account + Zalo-Cloud-approved templates (2-3 business days); promotional content needs higher OA permission tier. Campaign creation manual, dispatch/reporting automated.` — source: sapo.vn/blog/tai-kich-hoat-mua-sam-tu-khach-hang-cu, undated, accessed: 2026-11-05, confidence: high (detailed, but same eSMS backend as above — not fully independent)
- `Sapo has promoted expansion into Zalo Mini App as a sales channel via webinar announcement — unclear if Sapo-built or partner-enabled.` — source: sapo.vn webinar blog, undated, accessed: 2026-11-05, confidence: low
- `Third-party (Abaha) Zalo Mini App syncs bidirectionally with Sapo Omni/Sapo Web (products, inventory, orders, customers); NOT supported for SapoGO/SapoExpress. This is a partner integration, not a Sapo-built Mini App.` — source: zalo.abaha.vn, undated, accessed: 2026-11-05, confidence: medium
- `Sapo's app marketplace lists "Mini App CNV Loyalty" — a CNV-branded loyalty Zalo Mini App via a CNV x Sapo partnership.` — source: sapo.vn/blog/mini-app-cnv-loyalty-da-co-mat-tren-sapo + loyaltynetwork.com.vn, undated, accessed: 2026-11-05, confidence: medium

### Customer sentiment
- `Third-party review (tudongchat.com) of Chat OmniAI mentions Zalo OA only in passing as one aggregated channel; general (non-Zalo) complaints: steep setup learning curve, rigid NLU/intent matching, AI prompt character limits.` — accessed: 2026-11-05, confidence: low (not Zalo-specific)

### Could not find / verify
- Whether ZNS is sent via Sapo's own native Zalo Cloud/BSP integration or only through the eSMS third-party app (evidence suggests the latter).
- Real-time vs. polling latency of Zalo OA↔Sapo FnB order sync.
- Whether Chat OmniAI supports OA-wide broadcast (vs. only 1:1 chat) — broadcast appears to live in the separate Sapo Hub module.
- Whether a Sapo-built (not partner) native Zalo Mini App storefront exists.
- No direct user complaints/praise specifically naming Sapo's Zalo features found.
- Whether OA follower/fan list management (vs. chat-thread management) is a distinct Sapo feature.

### Leads
- Fetch help.sapo.vn Chat OmniAI↔Zalo page and report pages in full (not via summarizer).
- Fetch "Thêm mới kịch bản Chatbot AI" in full for chatbot trigger mechanics (rules-based vs LLM).
- Check Sapo app marketplace for full "Zalo" category app roster.
- Search Vietnamese forums/FB groups and Google Play reviews for "Chat OmniAI" + Zalo sentiment directly.
- Clarify whether ZNS sending is billed/gated via eSMS marketplace app vs. native Sapo (architecture-relevant, not pricing).
- Investigate Zalo Mini App cart-abandonment recovery / loyalty-point redemption via Sapo — not found.
