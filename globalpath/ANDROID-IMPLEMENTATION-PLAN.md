# GlobalPath Android — Flutter Implementation Plan

**Status:** Architecture and delivery plan  
**Product:** GlobalPath  
**Repository:** `ndatimanajeande-a11y/ndatimanajeande-a11y.github.io`  
**Existing web location:** `/globalpath/`  
**Proposed mobile location:** `/globalpath/mobile/`  
**Primary platform:** Android  
**Framework:** Flutter (Dart)

## 1. Product direction

GlobalPath is an independent, country-aware opportunity navigation platform for people worldwide. The Android app should help users move through:

**Discover → Check fit → Prepare → Apply → Transition → Grow and contribute**

It should connect six systems:
1. Education and financial aid
2. Skills and proof of ability
3. Work and livelihoods
4. Leadership and networks
5. Enterprise and innovation
6. Access and protection

Essential opportunity discovery should remain free. The app must not imply that a listing guarantees eligibility, admission, employment, funding or payment.

## 2. Repository and delivery strategy

Keep the existing GitHub Pages website intact. Create the Flutter application in `globalpath/mobile/` so mobile source, assets, tests and Android configuration are versioned alongside the web product without replacing its current files.

Suggested structure:

```
globalpath/
  index.html
  about.html
  ecosystem.html
  pathways.html
  privacy.html
  terms.html
  README.md
  ANDROID-IMPLEMENTATION-PLAN.md
  mobile/
    README.md
    pubspec.yaml
    lib/
      main.dart
      app/
      core/
      features/
        auth/
        onboarding/
        discover/
        opportunity_details/
        matching/
        saved/
        applications/
        profile/
        pathway/
        mentorship/
        notifications/
        safety/
    test/
    integration_test/
    android/
```

Do not move or rewrite the website as part of the initial mobile setup. Keep shared product terminology and design tokens consistent across web and app.

## 3. Recommended architecture

Use Flutter with feature-first organization and a clear separation between presentation, domain and data access.

- **UI:** Flutter Material 3, responsive layouts, accessible controls and reusable components.
- **State management:** Riverpod.
- **Navigation:** go_router.
- **Backend:** Supabase for managed authentication, PostgreSQL, row-level security, storage and Edge Functions.
- **Local persistence:** shared_preferences for non-sensitive preferences; an encrypted local store only if a justified sensitive offline use case is added.
- **Networking:** a typed API/repository layer with explicit loading, empty, offline and error states.
- **Notifications:** Firebase Cloud Messaging after consent and backend notification rules are implemented.
- **AI:** server-side calls through a protected Supabase Edge Function. Never ship provider secrets or AI API keys in the Flutter application.
- **Quality:** unit, widget and integration tests; automated formatting and analysis in GitHub Actions.

This is a proposed architecture, not a claim that these services are already connected. Confirm service accounts, pricing, data location, privacy obligations and operating costs before enabling production services.

## 4. Main application experience

### A. Onboarding and accounts
- Welcome and product explanation.
- Email sign-up, sign-in, sign-out and password recovery.
- Optional Google sign-in only after provider configuration.
- Country of residence, preferred language, education/career stage and interests.
- Clear consent and privacy explanation.
- Allow browsing public opportunities before requiring an account.

### B. Home and Discover
- Search across scholarships, study, internships, jobs, remote work, fellowships, skills and enterprise opportunities.
- Filters for category, country eligibility, location/remote status, education level, funding/payment and deadline.
- Opportunity cards with provider, category, location, deadline and source-check date.
- Pagination and saved searches.
- Distinguish verified official-source records, evergreen directories and unverified submissions.
- Never label a listing as currently open unless its official source and deadline have been checked.

### C. Opportunity detail and fit check
- Official provider and application link.
- Eligibility requirements and country restrictions.
- Deadline with timezone, required documents and costs.
- Funding, compensation and payout conditions where stated by the provider.
- Transparent fit checklist: matched, missing or unknown requirements.
- Explain that fit guidance is informational and does not predict selection.
- Report an outdated, suspicious or incorrect listing.

### D. AI Opportunity Assistant
- Help users translate their profile into search filters.
- Explain eligibility language and application requirements.
- Suggest preparation steps and relevant pathways.
- Explain why an opportunity was recommended and identify missing information.
- Cite the opportunity's official source and show when it was checked.
- Never invent deadlines, scholarships, employers, requirements or funding.
- Never make admission, employment or visa guarantees.
- Use server-side rate limits, abuse protection and cost controls.

### E. Saved opportunities and application tracker
- Save and remove opportunities.
- Track stages: interested, preparing, ready to apply, submitted, interview/assessment, offer, rejected, withdrawn.
- Store personal notes and user-entered deadlines.
- Show upcoming deadlines and user-controlled reminders.
- Clearly distinguish user-entered status from provider-confirmed status.
- Synchronize account data across devices.

### F. Student and professional profile
- Education, qualifications, skills, interests, experience and languages.
- Portfolio and public project links.
- Profile completeness guidance.
- User controls for visibility and deletion.
- Do not request sensitive documents unless a secure, justified workflow exists.

### G. Pathway planner
- Support study, work, leadership, skills and entrepreneurship goals.
- Turn a goal into ordered, editable preparation steps.
- Connect each suggested step to relevant opportunities or trusted resources.
- Allow users to revise their goal and track progress.

### H. Mentorship
- Mentor discovery and profile pages.
- Clear session scope, price and availability.
- Booking and payment only after verified providers, secure payment integration, cancellation/refund rules and support processes are in place.
- Do not simulate successful bookings or payments in the prototype.

### I. Notifications
- In-app notification centre.
- Optional push notifications for saved opportunities and application reminders.
- User-controlled categories, frequency and quiet hours.
- Do not send deadline alerts based on stale or unverified dates.

### J. Safety and support
- Scam warnings and reporting.
- Official-source links.
- Never ask users to share passwords, one-time codes or recruiter fees.
- Explain remote contractor versus employee arrangements.
- Provide contact and issue-reporting routes.

## 5. Backend data model

Initial proposed tables:

- `profiles`: user profile and preferences.
- `opportunities`: normalized opportunity records.
- `providers`: organizations and official source domains.
- `opportunity_sources`: source URL, checked timestamp, evidence and source status.
- `saved_opportunities`: user-to-opportunity saved relation.
- `applications`: user status, notes and user-entered dates.
- `pathways`: user goals and pathway metadata.
- `pathway_steps`: ordered steps and completion state.
- `mentors`: mentor profiles and service details.
- `mentor_availability`: available time slots.
- `bookings`: booking lifecycle; only enabled with secure booking/payment flows.
- `notifications`: user notification records and delivery state.
- `reports`: user-submitted listing or safety reports.

Use UUID primary keys, created/updated timestamps, foreign keys, indexes and explicit constraints. Apply Row Level Security to every user-owned table. Users must only read or modify their own profile, saved records, applications, pathways and notifications. Public opportunity reads should expose only approved fields. Administrative listing changes must use trusted server-side roles, never client-side elevated keys.

## 6. Opportunity quality and trust rules

Every opportunity record should capture:
- Official provider name and official URL.
- Category and opportunity type.
- Eligible nationalities/residencies and education/career stage.
- Location and remote-work restrictions.
- Deadline, timezone and whether the deadline is confirmed.
- Funding, salary, fees and payout conditions when stated.
- Required documents and application steps.
- Source status and last-checked timestamp.
- Editorial notes and review status.

Start with a curated dataset sourced from official providers. Add a review workflow before allowing community submissions. Do not scrape sites in ways that violate provider terms. Expired or uncertain opportunities should be clearly labelled or removed from active discovery.

## 7. Design system

Carry forward the existing GlobalPath identity:
- Navy: `#102A43`
- Blue: `#1769AA`
- Teal: `#0F9D8A`
- Ink: `#182B3A`
- Muted text: `#637587`
- Background: `#F5F8FB`
- White: `#FFFFFF`
- Gold accent: `#F2B84B`

Design requirements:
- Material 3 with a distinctive GlobalPath theme.
- Bottom navigation for Home, Discover, Saved, Applications and Profile.
- Clear hierarchy and readable typography.
- Accessible contrast, screen-reader labels and large touch targets.
- Low-bandwidth friendly screens and compressed images.
- Useful loading, error, empty and offline states.
- No fabricated statistics, ratings or testimonials.

## 8. Security, privacy and compliance

Before public account launch:
- Publish an updated privacy notice describing the actual backend, data categories, purposes, retention and user rights.
- Add account deletion and data export/request processes.
- Obtain consent for optional notifications and analytics.
- Keep secrets only in server-side secret storage.
- Enforce RLS and test cross-user access denial.
- Validate and sanitize user input on the server.
- Use signed, time-limited document URLs if secure document storage is introduced.
- Minimize collection of personal data and avoid collecting passport/identity documents by default.
- Review applicable privacy and consumer-protection requirements in launch markets.
- Configure app signing and protect release credentials.

## 9. Delivery phases and acceptance criteria

### Phase 0 — Repository and product foundation
- Preserve the existing website.
- Add this plan and a mobile project README.
- Confirm Flutter SDK and Android toolchain versions on the development machine.
- Agree package identifier, app display name, supported minimum Android version and brand assets.

**Done when:** the mobile folder is documented and the app's build environment is reproducible.

### Phase 1 — Flutter foundation
- Generate Flutter project under `globalpath/mobile/`.
- Add theme, routing, app shell, navigation and reusable UI.
- Add lint rules and CI for formatting, analysis and tests.

**Done when:** debug Android build runs and all initial checks pass.

### Phase 2 — Core offline-first experience
- Implement onboarding/profile draft, Discover UI, opportunity details, filters, saved items and pathway planner using clearly labelled sample data.
- Add local persistence for safe, non-sensitive user preferences.
- Build loading, empty, offline and error states.

**Done when:** core screens are navigable and tested without pretending sample records are live listings.

### Phase 3 — Backend and accounts
- Configure Supabase project and environments.
- Create schema, migrations, RLS policies and seed process.
- Implement authentication, profile sync, saved opportunities and application tracking.
- Add account deletion and privacy controls.

**Done when:** two test accounts cannot access each other's private data and data synchronizes correctly.

### Phase 4 — Trusted opportunity operations
- Create an admin/editor workflow for official-source records.
- Implement source checking, expiry handling, reports and audit history.
- Add pagination and server-side search/filtering.

**Done when:** every published listing has a source, status and check date, and stale records are handled safely.

### Phase 5 — AI and notifications
- Add protected AI Edge Function, grounded retrieval from approved opportunity data, prompt-injection defenses, quotas and cost monitoring.
- Add notification preferences and verified reminder logic.

**Done when:** AI responses are grounded in available records, disclose uncertainty and never expose secrets; notification tests confirm correct user targeting.

### Phase 6 — Mentorship and transactions
- Validate mentor onboarding, availability, booking lifecycle and support process.
- Integrate a suitable payment provider only after business, regulatory and technical checks.
- Implement refunds, cancellations, receipts and dispute handling before accepting real payments.

**Done when:** end-to-end booking and payment tests pass in sandbox, with no false payment-success states.

### Phase 7 — Release readiness
- Test on multiple Android screen sizes and OS versions.
- Test accessibility, slow connections, interrupted requests and recovery.
- Complete security review, privacy review, store listing, screenshots, icon and support contact.
- Produce signed Android App Bundle (AAB) and internal testing release.
- Run a limited pilot before general Play Store launch.

**Done when:** release checklist is signed off and critical/high-severity defects are resolved.

## 10. Testing strategy

- Unit tests for eligibility rules, filters, data mapping and application status transitions.
- Widget tests for navigation, forms, opportunity cards and accessibility semantics.
- Repository tests for network failures, pagination and authentication state.
- RLS tests for cross-account isolation.
- Integration tests for sign-up, save, apply tracking, profile sync and account deletion.
- AI tests for unsupported claims, prompt injection, missing sources and sensitive data.
- Manual tests on lower-cost Android devices and constrained mobile networks.

## 11. Definition of complete

The product is not complete merely because an APK opens. A complete production release requires:
- Reliable Android navigation and core user journeys.
- Real authentication and secure cloud synchronization.
- Trusted, maintainable opportunity data.
- Working saved items, applications and pathway progress.
- Honest, source-grounded AI assistance.
- User-controlled notifications.
- Privacy, security, account deletion and support processes.
- Tested mentorship and payment workflows if enabled.
- A signed, tested Android release and a maintained website.

## 12. Decisions to confirm before implementation

1. Android application ID (proposed: `org.globalpath.app`, subject to availability and ownership).
2. Supabase project ownership, region and budget.
3. Initial supported languages (English first; Kinyarwanda and French can follow).
4. Initial launch countries and opportunity editorial coverage.
5. Whether mentorship payments are part of the first public release or a later release.

**Implementation principle:** build a complete product architecture, but release features in verified stages. Never represent a planned integration as a working service.
