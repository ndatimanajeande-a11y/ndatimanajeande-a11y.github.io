# GlobalPath

GlobalPath is an independent, country-aware opportunity navigation project for people worldwide. It connects education, skills, work, leadership, enterprise and the practical conditions needed to access them. The current public website remains an early static prototype.

## Live pages
- Main platform: https://ndatimanajeande-a11y.github.io/globalpath/\n- Learner workspace MVP: https://ndatimanajeande-a11y.github.io/globalpath/workspace.html
- About: https://ndatimanajeande-a11y.github.io/globalpath/about.html
- Global ecosystem and product strategy: https://ndatimanajeande-a11y.github.io/globalpath/ecosystem.html
- Pathway planner: https://ndatimanajeande-a11y.github.io/globalpath/pathways.html
- Privacy: https://ndatimanajeande-a11y.github.io/globalpath/privacy.html
- Terms: https://ndatimanajeande-a11y.github.io/globalpath/terms.html


## GlobalPath MVP hub (December 2026)

- MVP hub: https://ndatimanajeande-a11y.github.io/globalpath/mvp.html
- Homepage entry: https://ndatimanajeande-a11y.github.io/globalpath/
- Potential discovery: guided self-reflection covering interests, lived experience, preferred learning and access barriers. It is not an IQ test, diagnosis or automated eligibility decision.
- Opportunity directory: searchable official starting points across education, skills, work, volunteering and entrepreneurship, with pathway and region filters.
- Personal shortlist: visitors can save opportunities in browser storage and export their saved list as CSV.
- Personal action plan: visitors can copy or save a next-step plan on their device.
- The initial directory is intentionally a small starter collection of official portals, not a comprehensive global database or a list of currently open vacancies. Users must verify current deadlines, costs, eligibility and country restrictions with each provider.
- No account, server-side profile database, central form submission, live provider feed, real-time deadline tracking or automatic matching is implemented. Discovery answers and saved lists remain in the visitor's browser. Do not enter sensitive information.
- GlobalPath does not claim formal partnership with the organisations linked in the directory.


## Product direction

GlobalPath is designed around the journey: Discover → Check fit → Prepare → Apply → Transition → Grow and contribute. It is not intended to compete only on the number of listings. Its focus is country-aware clarity, official-source transparency, readiness guidance and connected routes between learning and livelihoods.

Six connected systems guide the product: education and financial aid; skills and proof of ability; work and livelihoods; leadership and networks; enterprise and innovation; and access and protection. Core discovery should remain free. GlobalPath is independent of any single school, employer, country programme or provider.

## What it includes
- Search and filter external scholarship, study, research, internship, work and gig platforms.
- Participant links for paid research and user interviews.
- Freelance marketplaces, microtask and online tutoring links.
- Browser-only profile, saved list and application status tracker.
- Search metadata, canonical URL, social sharing metadata, JSON-LD WebSite data, sitemap and robots file.

## Accuracy and safety
- Directory entries are starting points, not confirmed vacancies or guaranteed paid work.
- Providers control eligibility, country support, selection, availability, deadlines, fees and payouts.
- Check whether Rwanda is supported before signing up or investing time.
- Never pay a recruiter to access a job. Never share passwords or one-time codes.
- GlobalPath is not affiliated with Common App, any university, employer or linked provider.

## Technical limits
This is a static GitHub Pages prototype. Profile and saved data are stored in the visitor's browser local storage. It has no backend, real user accounts, secure document storage, live provider feeds, automatic deadline alerts, AI matching or server-side data synchronization. Do not store sensitive information in this prototype.

## Google indexing
After GitHub Pages is serving the page:
1. Add https://ndatimanajeande-a11y.github.io/ as a URL-prefix property in Google Search Console.
2. Verify ownership using one of Google's supported methods.
3. Submit https://ndatimanajeande-a11y.github.io/sitemap.xml.
4. Use URL Inspection on the GlobalPath URL and request indexing.
5. Recheck indexing and search performance over the following weeks. Indexing and ranking are controlled by Google and are not guaranteed.


## Publish or move the site

This folder is a self-contained static website. It does not need npm, a build command, a database or paid hosting.

### GitHub Pages (current hosting)
The parent repository is a GitHub Pages user site. Keep this folder at `globalpath/` and commit changes to `main`. The published address is `https://ndatimanajeande-a11y.github.io/globalpath/`. In repository **Settings → Pages**, the source should be **Deploy from a branch**, branch **main**, folder **/(root)**.

### Other static hosts
To move GlobalPath to another static host, upload the contents of this `globalpath/` folder as the site's document root. Ensure the host serves `index.html` by default and preserves the relative paths to `about.html`, `privacy.html` and `terms.html`. No environment variables or secret keys are required.

### Directory maintenance
Before adding or changing an entry:
1. Use the provider's official programme or careers page as the source.
2. Confirm the exact URL, current programme name, education stage, location, deadline, payment or funding conditions, and country restrictions.
3. Mark evergreen portals as directory resources, not open vacancies.
4. Add a deadline only when it is visible on the official current call. Remove or relabel expired calls promptly.
5. Never imply that a listing guarantees selection, income, admission or eligibility.

### Before adding backend features
The current browser-only privacy notice is accurate for this static prototype. If you add accounts, analytics, cookies beyond essential hosting, forms, cloud sync or a database, review security, consent, retention, access controls and the privacy notice before launch.


## Global Explorer prototype (December 2026)

A new country-to-country pathway planner is available at:
- Web: https://ndatimanajeande-a11y.github.io/globalpath/global-explorer.html
- Android source: [mobile/lib/main.dart](mobile/lib/main.dart) (Pathway tab)

The planner accepts open-text origin, destination and citizenship countries, plus an opportunity category, career/education stage and funding situation. It produces a practical checklist covering providers, eligibility, funding, immigration, work rights, living costs or programme preparation depending on the selected goal.

The web planner includes research shortcuts to help users locate official destination-country sources. Those links are search starting points, not verified listings. The planner does not yet query a live global opportunity database, calculate legal eligibility, or provide legal advice. The Android planner currently creates an on-device checklist and is also a prototype.

The worldwide product scope is not restricted to a predefined set of destination countries. Actual country information and opportunities must be added progressively with official sources, source URLs, verification status and last-checked dates. Citizenship, legal residence and current location must remain distinct data points.


## Africa 54 country pathway explorer

- Africa directory: https://ndatimanajeande-a11y.github.io/globalpath/africa-54.html
- Includes all 54 UN member states in Africa as selectable origin, destination and citizenship countries.
- Supports country-to-country planning across study, scholarships, work, internships, research, skills, leadership and entrepreneurship.
- Provides a shared research framework for education, funding, immigration, labour, enterprise and living information.

**Coverage status:** the 54-country selector and pathway-research prototype are implemented. This is not yet 54 fully researched country guides or a live verified opportunities database. Country-specific providers, rules, costs, calls and deadlines must be researched and verified progressively from official sources.

## Africa 54 country intelligence directory (December 2026)

- Country intelligence page: https://ndatimanajeande-a11y.github.io/globalpath/africa-country-intelligence.html
- Structured dataset: [data/africa-54.json](data/africa-54.json)
- Includes 54 UN African member-state records, ISO alpha-3 codes, African region, a national government portal starting point where identified, portal evidence notes, and separate sector research status fields for education, funding, work, mobility, enterprise and living.
- The directory deliberately distinguishes a national portal directory entry from a verified education, immigration, labour or scholarship source. Sector-specific links and live opportunity records remain marked for research until confirmed from competent official authorities.
- The African Union has 55 members; the Sahrawi Arab Democratic Republic is an AU member and is not included in the 54 UN-member-state country dataset. See the AU member list for the distinction.


## Global country intelligence directory (December 2026)

- Global directory: https://ndatimanajeande-a11y.github.io/globalpath/global-country-intelligence.html
- Structured dataset: [data/global-140.json](data/global-140.json)
- Adds 140 country and territory records outside Africa across Asia (48), Europe (43), the Americas (35) and Oceania (14), using the UN DESA Country & City Portals directory as the starting-point reference.
- Ten entries currently have no portal URL confirmed in the reviewed UN DESA directory extract; these are left blank rather than guessed.
- The dataset contains ISO alpha-3 identifiers, regional groupings, government portal starting points, source references, and separate sector research fields for education, funding, work, mobility, enterprise and living.
- **Coverage limitation:** these are national portal directory starting points, not 140 fully researched country guides. Sector-specific official sources and opportunity records remain marked as pending until verified with competent authorities.
- UN DESA source: https://ekap.desa.un.org/Resources


## Final product suite and market direction

- Product strategy: https://ndatimanajeande-a11y.github.io/globalpath/products.html
- Product sequence: Discover (Explorer) → Learn (Academy) → Prove (Talent Portfolio) → Connect (Opportunities) → Grow (GlobalPath 26 and community hubs) → long-term Institute/University vision.
- The product page separates existing prototypes and course materials from proposed services and future institutional ambitions. Do not market planned features as live.
- Initial market: Rwanda learners and community organisations, with a Rutsiro learning-circle test and online access. Expansion sequence: Rwanda → East Africa → wider African markets → global learners and diaspora, subject to country-by-country research and provider verification.
- Customer groups: learners/families; schools and TVET providers; youth/community organisations; employers/project owners; universities, foundations and development partners.
- Revenue design: keep core discovery and foundational learning free where possible; seek sponsored cohorts, institutional workshops, employer-paid services, grants and optional transparent coaching. Do not charge job seekers for access to vacancies or promise scholarships, jobs, visas or income.
- First validation: founder completes the course and portfolio; interview 15–20 learners and 5–10 organisations/employers; run a small learning circle; track completion, evidence of skills, verified applications and genuine next-step outcomes before scaling.
- Product limitations remain: static prototype; no live feeds, secure accounts, cloud-synced portfolio, verified job marketplace, automated matching, guaranteed income, confirmed university partnerships or accreditation.
- Market evidence to guide product decisions:
  - ILO, *Lifelong learning and skills for the future* (May 2026): https://www.ilo.org/publications/lifelong-learning-and-skills-future
  - UNESCO, Skills for the Future Global Platform: https://www.unesco.org/en/global-education-coalition/skills-academy/skills-future
  - Rwanda, National Employment and Skills Strategy 2024–2029: https://lmis.rw/media/resources/NESS_Abridged-2024-29-Final_web_lTJfljP.pdf
  - ILO/UNICEF, *Microcredentials for youth and work* (2025): https://www.ilo.org/publications/microcredentials-youth-and-work


## Global scale blueprint

- Global expansion and operating blueprint: https://ndatimanajeande-a11y.github.io/globalpath/global-scale.html
- Defines global-by-design principles, staged regional expansion, country launch standards, partner model, trust and safeguarding rules, operating roles, 12-month roadmap and outcome metrics.
- Global reach is a product ambition, not a claim of complete country verification. Country guides and opportunity records must be checked against official sources and dated before being presented as verified.


## Integrated learner workspace (December 2026)

- Workspace: https://ndatimanajeande-a11y.github.io/globalpath/workspace.html
- Connected modules: learner starting-point reflection, free Academy course links, locally stored talent portfolio, official opportunity and country pathway links, saved pathway shortlist, and personal action tracker.
- The workspace is a static, mobile-responsive browser MVP. Profile, portfolio, shortlist and action data are stored in browser local storage on the current device. There is no authentication, backend, cloud synchronization, central submission or administrator dashboard.
- Users can export their workspace data as JSON or clear local data from the Action tracker.
- Academy links lead to published course materials; these are learning resources, not an accredited degree or recognised university programme.
- The Rwanda GlobalPath 26 page is a separate pilot interest/application page. Do not imply that applications have been reviewed or that participants have been selected.
- Before inviting minors or collecting applications at scale, establish appropriate safeguarding, consent, privacy, data-retention and secure form-handling procedures.


## Global opportunity discovery hub (December 2026)

- Public hub: https://ndatimanajeande-a11y.github.io/globalpath/opportunity-universe.html
- Covers scholarships, financial aid, jobs, remote work, internships, fellowships, grants, research, apprenticeships, courses, competitions, sports, arts, volunteering, exchanges, entrepreneurship, humanitarian work and more.
- Links are discovery starting points. This is not an exhaustive worldwide catalogue or a live feed of all open opportunities. Every listing must be verified against the official provider, with eligibility, country restrictions, funding, costs, deadline and last-checked date recorded.
- Structured record template: [data/opportunity-record-template.json](data/opportunity-record-template.json).
- Never invent vacancies, deadlines, funding or partnerships. Keep closed calls archived and label unverified records clearly.
