## Zalo OA Platform — Baseline Capability Map

Method note: developers.zalo.me is a client-rendered SPA; direct fetch/rendering failed for most page bodies. Capability list below is derived mainly from the site's own route-slug manifest (first-party nav data) rather than fully-read prose — confidence marked medium unless separately confirmed.

- OA Messaging API: 3 categories — consultation/CS messages (tin tư vấn, 48h window), transaction messages (tin giao dịch), broadcast/communication messages (tin truyền thông) — each with own eligibility conditions. confidence: medium
- Anonymous-user messaging flow (text/image/file/sticker/reactions). confidence: medium
- Message management utilities: quota check, 48h-window check, history fetch, media upload. confidence: medium
- Interactive message templates: buttons, list templates, "request user info" templates. confidence: medium
- OA custom menu configuration. confidence: medium
- Voice call via OA + related webhook events. confidence: medium
- Follower/customer record management: list, get info, update custom fields, delete. confidence: medium
- Tag/label system for followers (webhook events for label created/assigned/deleted) — implies platform-level tagging/segmentation exists. confidence: medium
- Webhook event system: follow/unfollow, message events, button clicks, info-share consent, reactions, label events, anonymous-message events, call events. confidence: high (overview), medium (full catalog)
- OAuth/OA Access Token (3 documented flows). confidence: medium
- Zalo Login / Social API (consumer-facing OAuth, profile, share-link). confidence: medium
- Ads lead-data retrieval API (ties OA to Zalo Ads lead forms). confidence: medium
- Chatbot guidance appendix — "how to build an auto-reply chatbot with Zalo API" is a recommended pattern, not a distinct shipped product. confidence: medium
- API rate limiting documented. confidence: medium
- ZNS (Zalo Notification Service): separate product; supports RSA-encrypted send mode, dev-mode testing, "Journey" (multi-step automated sequences), template/quota/feedback retrieval APIs. confidence: medium
- Zalo Mini App: full in-app platform (docs.zaloplatforms.com, server-rendered, read directly) — SDK covers auth/profile, camera/media, device features (QR, location, biometric), storage, UI components, social features (friend-pick, share, OA widgets), ad slots, permission layer. confidence: high
- ZBS Template Message — listed as a top-level product, content not verified. confidence: low
- Mobile SDKs (iOS/Android) — listed, not read. confidence: low
- Website Social Plugins: Follow button, Follow widget, Interactive widget, Chat widget. confidence: medium
- Dev tooling: API Explorer, Token Debugger, Share-Debugging, DPoP Debugger.

### Could not verify
- Full prose of most OA doc pages (SPA blocked rendering).
- What "ZBS Template Message" does.
- Whether Zalo Mini App has a payment/IAP API.
- Permission-group breakdown for OA API.
- A "GMF" group-chat feature mentioned in one search snippet — unconfirmed.

### Leads
- Platform-level follower tagging/segmentation exists — check whether POS vendors expose this in their own UI or add their own taxonomy on top.
- Platform separates CS/transaction/broadcast messages with distinct eligibility — check which of the three each vendor actually exposes.
- Platform-native list/button templates exist — check if any vendor builds a richer in-chat catalog on top vs. plain text.
- ZNS "Journey" (automated sequences) is platform-native — check if any vendor exposes sequence-building vs. single sends only.
- Zalo Login (user-level OAuth) vs. OA messaging only — check which vendors implement full Zalo Login for storefront auth.
