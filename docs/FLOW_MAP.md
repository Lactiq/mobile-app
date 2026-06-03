# CareNet — user flows

Implementation order: **A → B → C → D → E+**

**When is a screen “done”?** See `WORKING_AGREEMENT.md` + `DEFINITION_OF_DONE.md`. Every button in **that task’s scope** must work. Pre-existing gaps in the codebase are listed in `CODEBASE_STATUS.md` (fix in the phase shown there—not left as empty handlers in a “done” task).

---

## Flow A — First launch (sign up) — Phase 2 target

```
splash
  │  (auto 800ms)
  ▼
onboarding (3 pages; Skip → last page; Get started → signUpPhone)
  ▼
signUpPhone  ←──► signUpEmail  (switch auth method)
  │  Continue → finishSignUp
  ▼
finishSignUp  (Agree & continue)
  ▼
communityAgreement  (Agree → notificationAgreement)
  ▼
notificationAgreement  (→ medicalAgreement)
  ▼
medicalAgreement  (→ medicalProfessional OR skip path TBD)
  ▼
medicalProfessional  (→ medicalEdit)
  ▼
medicalEdit  (Continue → dashboard)
  ▼
dashboard
```

### Phase 0 status (navigation wired?)

| Step | Wired | Notes |
|------|-------|-------|
| splash → onboarding | Yes | 800ms timer |
| onboarding → signUpPhone | Yes | Get started on last page |
| signUp → finishSignUp | Yes | Entry validation gates navigation |
| finishSignUp → community | Yes | Agree button |
| community → notification | Yes | |
| notification → medical | Yes | |
| medical → professional | Yes | |
| professional → medicalEdit | Yes | |
| medicalEdit → dashboard | Yes | Continue |

---

## Flow B — Returning user (sign in) — Phase 3

```
splash → onboarding OR sign-in entry (TBD)
signInPhone ←→ signInEmail
  Continue → dashboard
  Forgot Password? → enterEmail → enterPassword → signInEmail
```

---

## Flow C — Main shell — Phase 4

```
dashboard
  ├─ Tab 0: Home (Feed | Messages preview → messages route | Articles preview)
  ├─ Tab 1: Search shell
  ├─ Tab 2: Post shell
  ├─ Tab 3: Circles shell
  └─ Tab 4: Notifications feature screen
```

Drawer: open from Home avatar — Phase 4.

---

## Flow D — Messaging — Phase 5

```
messages -> chat (canonical seeded conversation page)
notification (standalone route and current dashboard notifications tab target)
```

Reachable via `Navigator.pushNamed(context, RouteName.messages)` from Home previews.
Notifications no longer embed their own fake app-level bottom navigation inside the page. Category tabs now filter the visible list for `All`, `Events`, `Appointment`, and `Messages`; `Payment` is explicitly disabled until payment notifications exist. Actionable cards currently route to `medicalEdit`, `messages`, `dashboard`, `appointments`, `readings`, `articles`, `emergency`, and `podcast`.

---

## Flow E — Health readings — Phase 6

```
readings -> manageReadings -> addDevice -> bloodSug
```

Current scope: `Add new Readings` opens `manageReadings`; selecting `Blood Sugar` continues into `addDevice`, which then routes to `bloodSug`. The `bloodSug` screen now supports a real local entry flow with validation, saved-state summary, short local history, simple trend summary, and delete actions for saved history rows; saved values flow back into the main `readings` dashboard card. `Download Readings` is explicitly deferred until the add-reading/device flow exists (see `DECISIONS.md` D005); menu affordances remain disabled until a later readings task.

---

## Flow E+ - Later

Health readings, appointments, emergency, feed content, communities, Q&A, profile, ads, subscriptions - see blueprint `routes.json`; add sections here before coding.

## Flow F - Appointments - Phase 7

```
appointments -> bookAppointment
```

Current scope: appointment notifications land on a real appointments screen with local upcoming/recent sections, and `Book appointment` now opens a real local booking form with clinician, visit type, preferred date, reason, validation, and a saved booking draft. That draft can now be confirmed locally or cancelled cleanly inside the same slice.

## Flow G - Emergency - Phase 8

```
emergency -> distressCall
```

Current scope: emergency notifications land on a real emergency screen with current status and update cards, and `Open distress call` now routes into a real local distress form with validation, saved update summary, and a local dispatch/clear step. Later backend escalation should replace that local dispatch confirmation without changing the screen flow.

## Flow H - Articles - Phase 9

```
articles (list) <-> article detail (same route state)
```

Current scope: article notifications land on a real articles reader. The route now supports local article list content, in-page detail view, and local read/saved state, while later content APIs and account sync should replace the data source without changing the list/detail flow.

## Flow I - Communities - Phase 10

```
circles -> discoverCommunities
circles -> communityProfile
circles -> createCommunity -> communityProfile
```

Current scope: the Circles tab now supports a real local communities screen with a working handoff into `discoverCommunities`, a blueprint-backed local `communityProfile` detail view, and a blueprint-backed local `createCommunity` form. Joining a discovered community updates shared local membership state and reflects back under `My communities` when the user returns. Creating a community now validates local form state, creates an owned local community, and hands off into an owner profile note. Community profiles expose local description, member previews, articles, and event sections. The communities lane intentionally stops here: invitation acceptance, delivery, media upload, posting, and moderation should wait for backend-backed workflows so the route flow can stay honest (see `DECISIONS.md` D007).

## Flow J - Q&A - Phase 11

```
dashboard Post tab -> qAAsk -> dashboard Post tab
dashboard Post tab -> qAAnswerRequests -> qAAnswerForYou -> commentAnswer
```

Current scope: the Post tab now hosts the first real Q&A slice instead of a shell. Users can see a local Q&A feed, follow authors locally, and open a real `qAAsk` form. The ask form validates required text plus a `What` / `How` / `Why` / `Where` question prefix, then returns the saved question to the feed as a local draft entry. The answer lane is now also real and local: `Answer requests` shows saved local answer drafts or an empty state, `Tagged questions` lists local tagged questions, and `Comment` lets the user submit a local answer back into that queue. The Q&A lane intentionally stops here: the blueprint `q-a-post` composer is deferred until a later phase defines real feed distribution, audience, and mixed post-vs-question rules, so we do not blur Q&A into a fake general posting system (see `DECISIONS.md` D008).

## Flow K - Account - Phase 12

```
dashboard drawer -> account -> deleteAccount
dashboard drawer -> account -> settings
dashboard drawer -> account -> changeAuthentication
dashboard drawer -> account -> changeAuthentication -> turnOnAuthentication
dashboard drawer -> account -> changeAuthentication -> turnOnAuthentication -> createPin
dashboard drawer -> account -> addPhoneNumber
dashboard drawer -> account -> addEmail
dashboard drawer -> account -> addEmail -> editEmail
dashboard drawer -> account -> addEmail -> editEmail -> enterPasswordToSave
dashboard drawer -> account -> addEmail -> changeEmail
dashboard drawer -> account -> password
```

Current scope: the dashboard drawer now routes `Profile` into a real local `Account` screen based on the blueprint account route. The account screen exposes local account rows for authentication, settings/profile editing, email, phone, password, and help, plus a real handoff into `Delete account`. `Settings & Profile` now opens a real local edit form with validation and local save for first name, last name, username, email, and bio. The delete flow validates local confirmation fields and offers a local `Deactivate your instead?` fallback modal. `Authentication` now opens `changeAuthentication`, a local two-step verification information screen with backend-gated security actions. `Email address` now opens `addEmail`, a local email-entry draft with validation and a verification-preparation seam that does not mutate the stored account email. The account lane still avoids real auth changes until backend/session contracts exist.

## Flow U - Change Authentication - Phase 22

```
account -> changeAuthentication
```

Current scope: `changeAuthentication` is now a registered route based on the blueprint `/change-authentication` screen. It shows two-step verification copy and keeps `Change PIN`, `Turn off`, and `Learn more` visibly locked/deferred because PIN changes, disabling two-step verification, and account safety help need backend re-authentication, session/audit rules, secure storage, and product-approved security copy.

This lane intentionally stops here: adjacent blueprint screens (`/create-pin`, `/confirm-pin-save`, `/turn-on-authentication`, `/enter-password-to-save`, and related phone/email/code verification routes) require real auth backend, re-authentication, secure PIN storage, device/session checks, audit logs, and product-approved account-security copy before they can be implemented honestly (see `DECISIONS.md` D019).

## Flow AC - Turn On Authentication - Phase 30

```
account -> changeAuthentication -> turnOnAuthentication
```

Current scope: `turnOnAuthentication` is now a registered route based on the blueprint `/turn-on-authentication` screen. The Change Authentication route exposes a `Review turn-on setup` handoff. The screen shows the two-step verification copy and keeps `Turn on` disabled because enabling 2FA requires PIN creation, secure storage, session/device checks, audit rules, and account persistence.

This lane intentionally stops here: enabling two-step verification requires PIN creation, secure PIN storage, session/device checks, audit/security notifications, recovery rules, and account persistence before it can be implemented honestly (see `DECISIONS.md` D027).

## Flow AD - Create PIN - Phase 31

```
account -> changeAuthentication -> turnOnAuthentication -> createPin
```

Current scope: `createPin` is now a registered route based on the blueprint `/create-pin` screen. The Turn On Authentication route exposes a `Review PIN setup` handoff. The screen validates empty and non-6-digit PIN values, then shows a local ready-for-secure-backend-storage summary for a valid 6-digit PIN without storing the PIN, confirming it, enabling 2FA, or mutating account state.

This lane intentionally stops here: creating a real two-step PIN requires PIN confirmation, secure PIN storage, session/device checks, audit/security notifications, account persistence, and recovery rules before it can be implemented honestly (see `DECISIONS.md` D028).

## Flow V - Add Phone Number - Phase 23

```
account -> addPhoneNumber
```

Current scope: `addPhoneNumber` is now a registered route based on the blueprint `/add-phone-number` screen. The Account `Phone number` row opens a local phone-entry draft. Empty/invalid phone values are blocked with inline validation, and a valid phone shows a local "ready for SMS verification" summary without changing the account phone number or pretending an OTP was sent. Real save, OTP delivery, code verification, phone uniqueness, rate limiting, and auth-session updates are deferred until backend/auth provider rules exist.

This lane intentionally stops here: adjacent blueprint screens (`/confirm-phone-number`, `/enter-code`, `/enter-code-to-save`, `/enter-password-to-save`, and `/change-phone-number`) require OTP/SMS delivery, code verification, password re-authentication, rate limiting, account-session updates, and account persistence before they can be implemented honestly (see `DECISIONS.md` D020).

## Flow W - Password - Phase 24

```
account -> password
```

Current scope: `password` is now a registered route based on the blueprint `/password` screen. The Account `Password` row opens a local password security information screen with the current local password hint. `Edit password` stays visibly locked/deferred because real password changes require backend re-authentication, current-password verification, password policy enforcement, session invalidation, recovery rules, and account persistence.

This lane intentionally stops here: adjacent blueprint screens (`/enter-password`, `/enter-password-to-save`, and `/enter-code-to-save`) require current-password verification, password policy enforcement, code confirmation, session invalidation, recovery/security notifications, and account persistence before they can be implemented honestly (see `DECISIONS.md` D021).

## Flow X - Add Email - Phase 25

```
account -> addEmail
```

Current scope: `addEmail` is now a registered route based on the blueprint `/add-email` screen. The Account `Email address` row opens a local email-entry draft. Empty/invalid email values are blocked with inline validation, and a valid email shows a local "ready for email verification" summary without changing the account email address or pretending a verification email was sent. Real save, verification delivery, uniqueness checks, auth-session updates, and account persistence are deferred until backend/auth provider rules exist.

This lane intentionally stops here: adjacent blueprint screens (`/change-email`, `/confirm-code-in-email`, `/enter-code`, and `/enter-code-to-save`) require verification email delivery, code confirmation, password re-authentication, rate limiting, account-session updates, recovery/security notifications, and account persistence before they can be implemented honestly (see `DECISIONS.md` D022).

## Flow Y - Change Email - Phase 26

```
account -> addEmail -> changeEmail
```

Current scope: `changeEmail` is now a registered route based on the blueprint `/change-email` screen. The Add Email route exposes a `Change existing email` handoff. The screen blocks empty, invalid, and unchanged email values, then shows a local "ready for code verification" summary for a different valid email without sending a code or changing the stored account email. Real verification delivery, code confirmation, auth-session updates, and account persistence remain deferred.

This lane intentionally stops here: adjacent blueprint screens (`/confirm-code-in-email`, `/enter-code`, `/enter-code-to-save`, and `/enter-password-to-save`) require verification-code delivery, code confirmation, password re-authentication, rate limiting, account-session updates, recovery/security notifications, and account persistence before they can be implemented honestly (see `DECISIONS.md` D023).

## Flow Z - Edit Email - Phase 27

```
account -> addEmail -> editEmail -> changeEmail
```

Current scope: `editEmail` is now a registered route based on the blueprint `/edit-email` screen. The Add Email route exposes a `Review current email` handoff. The screen shows the current local email as verified, hands `Edit email` to the existing `changeEmail` draft route, and keeps `Remove email` locked because removing an account email needs re-authentication, recovery rules, account-session updates, and account persistence.

This lane intentionally stops here: removing an email from an account can affect sign-in, recovery, auditability, and session safety. It requires password re-authentication, recovery rules, account-session updates, audit/security notifications, and account persistence before it can be implemented honestly (see `DECISIONS.md` D024).

## Flow AA - Enter Password To Save - Phase 28

```
account -> addEmail -> editEmail -> enterPasswordToSave
```

Current scope: `enterPasswordToSave` is now a registered route based on the blueprint `/enter-password-to-save` screen. The Edit Email route exposes a `Review password step` handoff. The screen validates empty and short password values, then shows a local "ready for backend re-authentication" summary for a valid-length password without verifying the password, unlocking removal, saving account changes, or mutating local account state.

This lane intentionally stops here: confirming a password for account changes requires real password verification, session/device checks, rate limiting, audit/security notifications, account mutation unlocks, and account persistence before it can be implemented honestly (see `DECISIONS.md` D025).

## Flow AB - Confirm Phone Number - Phase 29

```
account -> addPhoneNumber -> confirmPhoneNumber
```

Current scope: `confirmPhoneNumber` is now a registered route based on the blueprint `/confirm-phone-number` screen. The Add Phone Number route hands off to it only after local phone validation. The screen accepts or pre-fills a phone number, validates empty/short values, and shows a local ready-for-backend-OTP-verification summary. It does not send an OTP, verify a code, or mutate the stored account phone number. Real OTP delivery, code confirmation, phone uniqueness, session updates, rate limiting, audit/security notifications, and account persistence remain backend/provider replacement points.

This lane intentionally stops here: confirming a phone number requires OTP/SMS delivery, code confirmation, phone uniqueness checks, session updates, rate limiting, audit/security notifications, and account persistence before it can be implemented honestly (see `DECISIONS.md` D026).

## Flow L - Podcast - Phase 13

```
notification -> podcast
```

Current scope: podcast notifications now route to a real local podcast list based on the blueprint `/podcast` screen. The route shows local episode content, search/tab affordances, real app image assets, and a local `Watch` state that changes to `Watched locally`. The podcast lane intentionally stops here: streaming playback, episode APIs, comments, uploads/recording, saved-to-account sync, and search filtering are deferred backend/content integrations and should replace the local episode source without changing the notification-to-podcast route (see `DECISIONS.md` D010).

## Flow M - Search / Consultant Discovery - Phase 14

```
dashboard Search tab -> search
search -> local profile sheet
```

Current scope: the dashboard Search tab now hosts a real local consultant discovery slice based on the blueprint `/search` and `/search-find-a-consultant` references. Users can search local specialist data, filter by category, open a local profile sheet, and mark a consultation request locally. The search lane intentionally stops here: live availability, appointment time/type selection, calendar booking, payments, provider profile APIs, and real scheduling are explicit backend replacement points and are not faked in this slice (see `DECISIONS.md` D011).

## Flow N - Health Record - Phase 15

```
healthRecord
readings/bloodSug local state -> healthRecord
```

Current scope: `healthRecord` is now a registered route with a real local health-file summary based on the blueprint `/health-record` screen. It shows local vitals cards and reflects the latest saved blood sugar reading from the readings store. The health-record lane intentionally stops here: the `Download` affordance is visible but disabled/deferred until backend health-history, report export, and synced-vital support exists (see `DECISIONS.md` D012).

## Flow O - Saved Articles - Phase 16

```
articles -> save article locally
savedArticles -> saved list -> saved article detail
savedArticles -> articles
```

Current scope: `savedArticles` is now a registered route based on the blueprint `/saved-articles` screen. It reuses the existing local article content/store, shows an honest empty state, lists locally saved articles, opens a saved article detail view, marks reads locally, and removes saved articles. This lane intentionally stops here: account sync, `published-articles`, `subscribers`, `article-story`, drafts, creator publishing, author/publication analytics, comments, and content APIs remain backend/content integration work rather than being faked inside this route (see `DECISIONS.md` D013).

## Flow P - Case Studies - Phase 17

```
caseStudies -> case study detail (same route state)
```

Current scope: `caseStudies` is now a registered route based on the blueprint `/case-studies` and `/case-study-story` screens. It shows local case-study content, working `All` / `Case studies` / `Best` filters, in-page detail reading, and local read state. This lane intentionally stops here: content APIs, verified clinical review, author/publication records, comments, sharing, saved-to-account sync, and moderation should replace the local source without changing the list/detail flow (see `DECISIONS.md` D014).

## Flow Q - Public Profile - Phase 18

```
publicProfile -> messages
publicProfile -> bookAppointment
```

Current scope: `publicProfile` is now a registered route based on the blueprint `/profile-view-from-user` screen. It shows a read-only local professional profile with article previews, specializations, contact details, about text, and profile sections. `Message` routes to the existing messages screen and `Schedule` routes to the existing local booking form. This lane intentionally stops here: portfolio, podcast/media profile content, sharing, provider scheduling, public reviews/testimonies, verified public identity, profile APIs, and subscription/upgrade behavior are deferred until backend/product rules exist (see `DECISIONS.md` D015).

## Flow R - Owner Circle Profile - Phase 19

```
ownerCircleProfile
createCommunity -> ownerCircleProfile owner variant
```

Current scope: `ownerCircleProfile` is now a registered route based on the blueprint `/owner-circle-profile` screen. It reuses the community profile surface in owner mode with local owner-circle content, member previews, articles, coming/recent events, and an explicit owner settings section. The owner-circle lane intentionally stops here: permissions, member invitations, role changes, moderation, editing circle details, sharing, favourites sync, reporting, exiting, and destructive circle deletion need backend/community-management and product safety rules before they can be implemented honestly (see `DECISIONS.md` D016).

## Flow S - Manage Profile - Phase 20

```
manageProfile -> settings
manageProfile -> messages
```

Current scope: `manageProfile` is now a registered route based on the blueprint `/manage-profile` screen. It shows local professional profile management sections for Basic, About, Business schedule, and Articles. `Edit` reuses the existing local `settings` form and `Message` opens the existing messages route. The manage-profile lane intentionally stops here: deeper profile editing, business schedule persistence, event management, ads/boosting, payment/ad-review rules, media/podcast management, sharing, member management, group-detail persistence, and creator verification need backend/product contracts before they can be implemented honestly (see `DECISIONS.md` D017).

Backend replacement target: keep the screen -> profile state/controller -> profile repository boundary when this lane resumes. The repository should expose a profile summary read model, profile/basic update result states, business-hours read/update operations, article/media summary reads, and explicit unavailable/error states for gated capabilities. Backend integration should replace the local source behind that boundary, not rewrite the `manageProfile` route or its existing settings/messages handoffs.

## Flow T - Manage Portfolio - Phase 21

```
manageProfile -> managePortfolio
managePortfolio -> settings
managePortfolio -> messages
```

Current scope: `managePortfolio` is now a registered route based on the blueprint `/manage-portfolio` screen. `Manage Profile` hands off from the `Articles` section into a local managed portfolio surface with `Page` / `Circles` tabs, local portfolio content, and a replaceable local portfolio store. `Edit` opens the existing local `settings` form and `Message` opens the existing messages route. Events, Boost, Podcast, Share, Add new article, Upload new podcast, and Upgrade stay visibly disabled/deferred because publishing, media upload, subscriptions, payments, moderation, and product-approved sharing need backend/product contracts before they can be implemented honestly.

This lane intentionally stops here: the adjacent blueprint screens (`/add-new-article`, `/add-new-podcast`, `/recording`, `/adverise`, `/design-ad`, `/budget-duration`, `/payment-details`, `/select-payment-method`, and subscription plan screens) cross into creator publishing, media processing, ad review, subscriptions, and payments. Those should resume only after backend/product contracts exist (see `DECISIONS.md` D018).
