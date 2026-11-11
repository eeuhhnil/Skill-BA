## MISA eShop — Zalo OA Integration Digest

### Features found
- `Official "Kết nối Zalo OA" feature: Settings > Sales Channel List > Zalo OA > Connect, via QR-code scan from the Zalo mobile app.` — source: helpeshop.misa.vn/kb/ket-noi-zalo-oa, undated, accessed: 2026-11-05, confidence: high (official help doc)
- `Deeper integration via "OCM" (omnichannel) module: once linked, goods/inventory/order info auto-syncs every 15 minutes, plus a manual "Đồng bộ ngay" button; products auto-matched by SKU/name, manual reconciliation for duplicates; inventory push OCM→Zalo can be toggled off.` — source: helpeshop.misa.vn/v1/kb/trien_khai_zalo, undated, accessed: 2026-11-05, confidence: high. Sync is bidirectional, scheduled (15-min) + on-demand manual — not real-time.
- `Order creation directly inside Zalo OA chat with auto-save of customer info/products/address, part of the OCM connect flow.` — source: misaeshop.vn/39407 blog + misaeshop.vn/4277, pub ~2026, accessed: 2026-11-05, confidence: medium (blog/marketing copy, same-domain sources)
- `Automatic ZNS messages: order confirmation, delivery notification, post-purchase thank-you/loyalty-point message — but NOT found on the official help-center (helpeshop.misa.vn) pages, only on misaeshop.vn marketing/blog articles.` — source: misaeshop.vn/39407, misaeshop.vn/9222, pub 2026, accessed: 2026-11-05, confidence: medium (possible gap between documented and marketed capability)
- `Broadcast/remarketing messages to multiple customers using saved purchase history/value for targeting.` — source: misaeshop.vn/39407, pub 2026, accessed: 2026-11-05, confidence: low-medium (single blog source)
- `A separate bulk Zalo ZNS feature ("Tạo và gửi tin nhắn Zalo ZNS hàng loạt") exists but lives under MISA AI Marketing / AMIS CRM / LOMAS product lines, NOT confirmed as part of MISA eShop itself.` — source: helpaimarketing.misa.vn, helpcrm.misa.vn, lomashelp.misa.vn, undated, accessed: 2026-11-05, confidence: high that the feature exists elsewhere in the MISA family; low that it's in eShop specifically — important product-line boundary.
- `MISA CukCuk (separate F&B product) has its own Zalo ZNS integration via a third-party integrator (Hexasync), not MISA's own docs.` — source: hexasync.vn, undated, accessed: 2026-11-05, confidence: low (not independently verified, page not deep-fetched)

### Explicitly not found
- Zalo chatbot/auto-reply on OA — no mention anywhere.
- OA follower/subscriber management as a distinct feature.
- Zalo Mini App integration for eShop.
- Dedicated membership/loyalty card tied to Zalo beyond the single point-accumulation ZNS message example.

### Customer sentiment
- `General (non-Zalo) MISA eShop complaints via App Store synthesis: missing e-invoicing features, instability/data loss, cluttered UI with paid-tier-locked features, customer-service complaints.` — source: aggregated via WebSearch citing apps.apple.com + tino.vn, undated, accessed: 2026-11-05, confidence: low, not Zalo-specific. No sentiment found specifically about the Zalo OA/ZNS feature.

### Could not find / verify
- Independent (non-MISA) confirmation that ZNS auto-send-after-purchase is live inside eShop specifically (vs. MISA LOMAS/CRM/AI Marketing).
- Whether order-data sync (vs. product/inventory, documented at 15-min) is real-time or batch.
- Any Zalo-specific user sentiment (positive or negative).

### Leads
- Fetch full helpeshop.misa.vn KB index for additional Zalo-tagged articles.
- Check misaeshop.vn/4277 directly for more OCM/Zalo sync detail.
- Clarify "ZaloShop" (e-commerce storefront) vs. "Zalo OA messaging/chat" as two distinct MISA integrations — important to disambiguate before EasyPOS scopes its own build.
- Search Vietnamese FB groups for MISA eShop users directly for Zalo-specific sentiment.
- Confirm with MISA whether bulk ZNS/loyalty messaging requires a separate AI Marketing/CRM/LOMAS subscription alongside eShop.
