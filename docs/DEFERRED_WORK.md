# Deferred work and backend replacement map

Purpose: one place to see what is intentionally local, disabled, or deferred so later work does not lose the path.

Rule: do not implement a deferred item until a task in `AI_HANDOFF.md` marks it `NEXT`, and do not fake backend/payment/media behavior to make a screen look complete.

---

## Backend replacement seams

| Area | Current honest behavior | Deferred / backend needed later | Main files | Decision |
|------|--------------------------|----------------------------------|------------|----------|
| Auth providers | Google, Facebook, and Apple sign-up rows render disabled | Real provider setup, tokens, error states, account linking | `lib/features/Authentication/presentation/pages/sign_up_phone.dart`, `lib/features/Authentication/presentation/pages/sign_up_email.dart` | D002 |
| API/auth backend | Sign-up, sign-in, password reset, and account settings use local/client validation only | API base URL, auth/session storage, refresh, server validation, account persistence | `lib/core/services/api_service.dart`, auth pages, account store | Open backend decision |
| Readings export | `Download Readings` is explicitly deferred | Real report generation, file download/share, backend history query | `lib/features/Home/presentation/pages/readings.dart` | D005 |
| Blood sugar readings | Local entry/history/trend/delete state | Backend readings model, multi-device sync, additional vital types, export integration | `lib/features/Home/presentation/state/readings_local_store.dart`, `lib/features/Home/presentation/pages/blood_sug_shell.dart` | D005 |
| Health record | Local health-file summary cards reflect the readings store for blood sugar | Backend health-history API, report/export generation, additional synced vital types | `lib/features/Home/presentation/pages/health_record_shell.dart`, `lib/features/Home/presentation/state/readings_local_store.dart` | D012 |
| Appointments | Local upcoming/recent content and local booking draft lifecycle | Provider availability, calendar slots, appointment API, reminders, cancellation policy | `lib/features/Home/presentation/pages/appointments_shell.dart` | D011 affects booking |
| Emergency | Local distress update and dispatch/clear state | Real emergency escalation, location permissions, dispatch backend, contact center/status webhooks | `lib/features/Home/presentation/pages/emergency_shell.dart` | Backend decision needed |
| Articles / saved articles | Local article list/detail plus saved/read state; `savedArticles` lists locally saved articles and supports read/remove behavior | Content API, saved-to-account sync, `published-articles`, `subscribers`, `article-story`, drafts, author profiles, comments/reactions, creator publishing, publication analytics, moderation | `lib/features/Home/presentation/pages/articles_shell.dart`, `lib/features/Home/presentation/pages/saved_articles_shell.dart`, `lib/features/Home/presentation/state/articles_local_store.dart` | D006, D013 |
| Case studies | Local case-study list/detail, filters, and read state | Content API, verified clinical review, author/publication records, comments, sharing, saved-to-account sync, moderation | `lib/features/Home/presentation/pages/case_studies_shell.dart`, `lib/features/Home/presentation/state/case_studies_local_store.dart` | D014 |
| Communities | Local discover/join/profile/create flow plus owner-circle profile with locked owner settings | Invitations, delivery, media upload, posts, moderation, permissions, member management, role changes, editing circle details, sharing, favourites sync, reporting, exiting, destructive circle actions, membership approvals, community backend | `lib/features/Home/presentation/pages/circles_shell.dart`, `community_profile_page.dart`, `create_community_page.dart`, `communities_local_store.dart` | D007, D016 |
| Q&A | Local Q&A feed, ask, answer requests, tagged questions, answer draft state | Feed distribution, audience rules, moderation, notifications, mixed post/question composer | `lib/features/Home/presentation/pages/qa_shell.dart`, `lib/features/Home/presentation/state/qa_local_store.dart` | D008 |
| Account | Local account/settings/delete/deactivate flows plus local account-security draft routes for phone/email/password changes | Public profile, change-auth security, support, scheduling, creator/public identity, destructive account APIs, OTP/code delivery, account-session updates, persistence, audit/security notifications | `lib/features/Home/presentation/pages/account_shell.dart`, `lib/features/Home/presentation/pages/add_phone_number_shell.dart`, `lib/features/Home/presentation/pages/confirm_phone_number_shell.dart`, `lib/features/Home/presentation/state/account_local_store.dart` | D009, D020 |
| Change authentication | Local two-step verification information route; Change PIN, Turn off, and Learn more are locked/deferred | Auth backend, re-authentication, secure PIN storage, device/session verification, audit logs, disable-2FA rules, phone/email/code verification, product-approved security help copy | `lib/features/Home/presentation/pages/change_authentication_shell.dart` | D019 |
| Turn on authentication | Local two-step verification review route; Turn on stays disabled | PIN creation, secure PIN storage, session/device checks, audit/security notifications, account persistence, recovery rules | `lib/features/Home/presentation/pages/turn_on_authentication_shell.dart` | D027 |
| Create PIN | Local PIN-format route; valid 6-digit PINs can be prepared for secure backend storage but are not saved and do not enable 2FA | PIN confirmation, secure PIN storage, session/device checks, audit/security notifications, account persistence, recovery rules | `lib/features/Home/presentation/pages/create_pin_shell.dart` | D028 |
| Add phone number | Local phone-entry draft route; valid phones can be prepared for verification but do not update the account or send OTP | SMS/OTP provider, code verification, phone uniqueness, password re-authentication, rate limiting, auth-session update, account persistence, recovery/security copy | `lib/features/Home/presentation/pages/add_phone_number_shell.dart`, `lib/features/Home/presentation/state/account_local_store.dart` | D020 |
| Confirm phone number | Local phone confirmation draft route; valid phone numbers can be prepared for backend OTP verification but no OTP is sent and no account phone changes | SMS/OTP provider, code confirmation, phone uniqueness, session updates, rate limiting, audit/security notifications, account persistence | `lib/features/Home/presentation/pages/confirm_phone_number_shell.dart`, `lib/features/Home/presentation/state/account_local_store.dart` | D026 |
| Add email | Local email-entry draft route; valid email addresses can be prepared for verification but do not update the account or send verification | Verification email provider, code confirmation, email uniqueness checks, password re-authentication, rate limiting, auth-session update, account persistence, recovery/security copy | `lib/features/Home/presentation/pages/add_email_shell.dart`, `lib/features/Home/presentation/state/account_local_store.dart` | D022 |
| Edit email | Local current-email management route; current email shows verified, edit hands off to `changeEmail`, and remove stays disabled | Email removal API, password re-authentication, recovery rules, account-session update, account persistence, audit/security notifications | `lib/features/Home/presentation/pages/edit_email_shell.dart`, `lib/features/Home/presentation/state/account_local_store.dart` | D024 |
| Enter password to save | Local password-entry route; valid-length passwords can be prepared for backend re-authentication but are not verified and do not unlock/save account changes | Auth backend password verification, session/device checks, rate limiting, audit/security notifications, account mutation unlocks, account persistence, recovery rules | `lib/features/Home/presentation/pages/enter_password_to_save_shell.dart`, `lib/features/Home/presentation/state/account_local_store.dart` | D025 |
| Change email | Local change-email draft route; different valid emails can be prepared for code verification but do not update the account or send verification | Verification email provider, code confirmation, email uniqueness checks, password re-authentication, rate limiting, auth-session update, account persistence, recovery/security copy | `lib/features/Home/presentation/pages/change_email_shell.dart`, `lib/features/Home/presentation/state/account_local_store.dart` | D023 |
| Password | Local password security information route; Edit password is locked/deferred | Auth backend, current-password verification, password policy, password reset/change API, code confirmation, session invalidation, recovery/security notifications, account persistence | `lib/features/Home/presentation/pages/password_shell.dart`, `lib/features/Home/presentation/state/account_local_store.dart` | D021 |
| Public profile | Local read-only professional profile; `Message` opens messages; `Schedule` opens local booking; portfolio/podcast/share are disabled | Profile API, creator portfolio, podcast/media profile content, product-approved sharing, provider scheduling, verified public identity, public reviews/testimonies, subscription/upgrade behavior | `lib/features/Home/presentation/pages/public_profile_shell.dart`, `lib/features/Home/presentation/state/public_profile_local_store.dart` | D015 |
| Manage profile | Local profile-management summary with Basic, About, Business schedule, and Articles sections; `Edit` opens local settings and `Message` opens messages; Events, Boost, Podcast, Share, member management, and group-detail edits are disabled | Profile update APIs, business schedule persistence, scheduling/event APIs, payment/ad-review rules, media/podcast APIs, product-approved sharing, community member management, group-detail persistence, creator verification | `lib/features/Home/presentation/pages/manage_profile_shell.dart`, `lib/features/Home/presentation/state/public_profile_local_store.dart` | D017 |
| Manage portfolio | Local managed portfolio surface with Page/Circles tabs, local portfolio content, and settings/messages handoffs; Add new article, Upload new podcast, Upgrade, Events, Boost, Podcast, and Share are disabled | Creator portfolio API, article draft/publish workflow, podcast upload/recording/processing, media ownership rules, moderation, subscription/payment/upgrade rules, ad-review rules, sharing/deep-link contracts, analytics | `lib/features/Home/presentation/pages/manage_portfolio_shell.dart`, `lib/features/Home/presentation/state/manage_portfolio_local_store.dart` | D018 |

### Manage profile backend replacement contract (for future implementation)

When `manageProfile` resumes, keep the existing route and screen flow. Replace the local source behind a profile-management state/repository boundary instead of rewriting the page.

Required backend/product contracts before enabling deeper controls:

| Capability | Required contract before enablement |
|------------|-------------------------------------|
| Basic profile editing | Authenticated profile read/update API; server validation for name, business name, category, address, website, email, and phone; conflict/error states |
| About/profile copy | Profile text update API; moderation/compliance rules for public medical claims |
| Business schedule | Business-hours read/update API; timezone, closed-day, 24-hour, appointment-only, and validation rules |
| Events | Event listing/create/update API; scheduling ownership rules and cancellation/error states |
| Boost/ads | Payment provider, ad budget rules, ad-review workflow, invoice/receipt handling, insufficient-funds states |
| Podcast/media | Media upload/processing API, ownership rules, playback/streaming contract, failure states |
| Share | Product-approved share targets, privacy rules, deep-link format, analytics rules |
| Members/group details | Community membership/role API, invite delivery, permission model, moderation rules, auditability |
| Creator verification | Verification status API, required documents/copy, review states, rejection/appeal behavior |
| Podcast | Local podcast list and local `Watch` state | Streaming playback, episode APIs, comments, uploads/recording, saved-to-account sync, search filtering | `lib/features/Home/presentation/pages/podcast_shell.dart`, `lib/features/Home/presentation/state/podcast_local_store.dart` | D010 |
| Search / consultants | Local specialist search/filter/profile sheet/request state | Live availability, appointment time/type selection, payment, real booking, provider-profile APIs | `lib/features/Home/presentation/pages/search_shell.dart`, `lib/features/Home/presentation/state/search_local_store.dart` | D011 |
| Notifications | Local notification list/categories and routes into built destinations | Push provider, read/unread sync, server notification payloads, payment notifications | `lib/features/Messaging/presentation/pages/Notification.dart` | Provider decision needed |
| Messaging/chat | Seeded local conversation and canonical chat route | Real conversations, realtime transport, attachments, read receipts, push notifications | `lib/features/Messaging/presentation/pages/Messages.dart`, `Chat.dart` | Backend decision needed |
| Payments/subscriptions/ads | Not built as frontend-ready flows yet | Payment provider, plan rules, invoices/receipts, ad budgets, campaign approvals | Blueprint payment/subscription/ad routes | Payment decision needed |
| Creator tools | Not built as frontend-ready flows yet | Creator profile, portfolio, article/podcast publishing, recording/upload APIs, moderation | Blueprint creator routes | Backend/product decision needed |

---

## Current rule for future slices

When a new slice touches one of the areas above:

1. Re-check the relevant blueprint folder and `routes.json`.
2. Build only the smallest honest local/frontend-ready behavior.
3. If the next step needs backend/payment/media/legal/provider rules, stop and add or update a `DECISIONS.md` row.
4. Update this file with any new local seam or replacement point.
