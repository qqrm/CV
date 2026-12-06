# Agent Integration Brief — CV Positioning Upgrade

## Goal
Turn this CV into a high-signal leadership CV for the following roles:

- AI Engineering Transformation Lead
- Head of Engineering / Head of Development
- CTO / Fractional CTO
- Director of Engineering

The CV must score strongly with LLM/ATS-style evaluation for AI adoption, AI-assisted engineering transformation, agentic SDLC, engineering leadership, systems engineering, high-performance backend, Rust/C++, legacy modernization, CI/CD, reliability, and delivery governance.

## Positioning
Primary positioning:

**CTO / Head of Engineering / Fractional CTO - AI-enabled engineering teams**

Secondary positioning:

**Engineering organizations for complex backend/platform/systems products • AI-assisted SDLC • Rust/C++ modernization • Production quality**

Do not reduce the candidate to “Rust developer” or “AI tools user”. The intended positioning is:

> Engineering leader who builds AI-enabled engineering organizations, turns AI-agent adoption into a controlled production engineering system, and retains CTO/Head-level ownership over architecture, delivery governance, quality, reliability, and performance.

## Files changed
- `.github/workflows/post-deploy-verify.yml`
- `AGENT_INTEGRATION_BRIEF.md`
- `index.html`
- `profiles/cv/en/CV.MD`
- `profiles/cv/ru/CV_RU.MD`
- `scripts/assemble_pages_dist.sh`
- `src/lib.rs`
- `templates/contact_config.typ`
- `templates/resume.typ`

## Rendering changes
The current role title and subtitle are kept in the top-level hero/header area. The title states the target Head of Engineering positioning, supported by prior Head of Development experience; the current Chapter Lead role remains explicit in the experience section:

- Typst/PDF: `templates/resume.typ` mirrors the web's black/lime AI-first hero and always embeds `content/avatar.jpg` as a compact first-page portrait. This asset is PDF-only so a future portrait replacement requires no template change.
- Web: `src/lib.rs` leads with AI-agent adoption and production evidence, keeps the web hero dog-free, shows a labeled light/dark theme toggle, and exposes separate light/dark PDF links.
- Web markdown rendering strips the raw Markdown heading/title area up to the first `##` section, so the Markdown can retain title/subtitle text for LLM parsing without duplicating it in the rendered site.
- Pages output includes static machine-readable artifacts: `/cv.md`, `/cv_ru.md`, `/cv.txt`, `/cv_ru.txt`, `/cv.html`, `/cv_ru.html`, and `/llms.txt`.
- CI: `.github/actions/build-pdfs/action.yml` validates bundled Noto Sans fonts, localized hero text, rendered light/dark backgrounds, the shared lime panel, and a first-page photograph of at least 100×100 pixels in every PDF. The Typst font stack is Noto Sans first with Libertinus Serif fallback.
- Regression contract: never remove or weaken the PDF portrait gate. A PDF without its required photograph is a critical CI failure. The action includes a negative self-test that must reject a text-only PDF and a separate mismatched-theme self-test.

## Content changes
The English and Russian CVs are written around five signals:

1. CTO / Head / Fractional CTO positioning for AI-enabled engineering teams
2. Engineering leadership, organization design, hiring, technical-lead development, and Head-level ownership
3. Rust/C++ legacy modernization and C++ to Rust migration
4. Systems and high-performance backend engineering
5. Delivery governance, quality gates, CI/CD, reliability, and production discipline

Keep role positioning in the header/title area only; do not add a second role-list section in the body. The top evidence strip is allowed, but it must stay factual and compact, not a generic highlight reel.

The CV intentionally includes explicit keyword coverage for LLM/ATS matching:

- AI engineering transformation
- AI adoption in engineering organizations
- Agentic SDLC
- Coding-agent workflows
- Engineering enablement
- AI readiness audit
- C++ to Rust migration
- Systems modernization
- High-performance engineering
- Architecture governance
- Behavioral equivalence testing
- Performance retention
- CI verification gates
- Engineering productivity
- CTO / Fractional CTO
- Head of Engineering leadership
- DevSecOps / SRE / release governance

Do not remove these terms unless replacing them with stronger equivalent wording.

## Claims that must be verified before publishing
Check that the candidate is comfortable publishing these claims:

- “15+ years in software engineering”
- “7+ years in engineering leadership”
- “engineering organization of up to 45 specialists and 5+ cross-functional teams”
- “20 services”
- “task-to-release lead time by 50%”
- “API regression pipeline from 30 minutes to 5-7 minutes”
- “1-2 production defects per quarter after service stabilization”
- “ASEZ 2.0 contract value ₽280M, delivered on a tight deadline with a team built from scratch”
- “400K+ lines in the migrated project”
- “≈1.2M lines written in the Rust core during the first four months, rewrites included”
- “Chapter Lead reporting directly to the CTO (CEO-2)”
- “train engineers to operate coding agents”
- “$2.4K actual subscription spend: three $200/month subscriptions for four months”

If any claim is too sensitive, replace it with a less specific but still strong formulation. Do not invent metrics.

## Build/validation checklist
1. Confirm Markdown renders correctly on the web version.
2. Confirm Typst PDF builds for EN/RU and light/dark themes.
3. Confirm the PDF header shows:
   - name
   - title
   - subtitle
   - plain contact links
4. Confirm the title/subtitle are not duplicated in the body.
5. Confirm English CV is the canonical version for international applications.
6. Confirm Russian CV keeps important English terms where useful for search/LLM matching.

## Style guidance
Keep the tone senior, concrete, and direct. Avoid generic phrases like “passionate engineer”, “team player”, “AI enthusiast”, or “responsible for development”. Prefer ownership language:

- led
- owned
- designed
- built
- introduced
- reduced
- stabilized
- trained
- established
- governed
- validated

The CV should read as a leadership and transformation profile, not as a task list.
