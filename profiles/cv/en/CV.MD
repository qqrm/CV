# Alexey Belyakov

**Head of Engineering — AI-native Software Factory**
Agentic SDLC • DevOps • DevSecOps/AppSec • SRE

Contacts: qqrm@vivaldi.net • Telegram: @leqqrm • LinkedIn: linkedin.com/in/qqrm • GitHub: github.com/qqrm • Moscow · open to relocation

## Summary
Head of Engineering building an AI-native software factory: agents execute application, platform, infrastructure, test, security and reliability engineering under explicit architecture, quality gates and human accountability. Generating code is cheap; only uncompromising engineering creates value. The operating model combines agentic SDLC, task decomposition, orchestration, independent verification, DevOps, DevSecOps/AppSec, SRE, observability, test automation, performance and reliability engineering. As Chapter Lead at an infrastructure software vendor, reporting directly to the CTO (CEO-2), I trained engineers to work with agents and governed delivery where LLM agents write all of the code. Selected highlights: a full C++→Rust migration of a software-defined storage product, 400K+ LOC in the migrated project, ≈1.2M Rust lines written in the first four months including rewrites, and $2.4K in direct tooling spend (3 subscriptions × 4 months × $200). My focus is leading AI-first engineering teams and scaling the software-factory model across engineering organizations, while retaining deep hands-on technical judgment in systems engineering.

Engineering manager with 15+ years in software development and 7+ years in engineering leadership, from technical lead to ownership of an organization of up to 45 specialists across 5+ cross-functional teams through team and tech leads. My technical foundation is C++/Rust systems engineering, distributed systems and DevOps. Built and scaled engineering teams, owned technical strategy and development and infrastructure budgets, and reduced task-to-release lead time by approximately 50%. Delivered a ₽260M enterprise system on a tight deadline: built the team from scratch, set up the engineering process, and shipped it to production, where it runs to this day.

Target roles: Head of Engineering, Director of Engineering, Engineering Manager of AI-first teams, AI Engineering Transformation Lead, CTO in a product company.

## Core competencies
**Engineering leadership:** engineering org design, Agile, Scrum and Kanban processes, running 1:1s, performance reviews, headcount planning, goal setting, hiring and onboarding, growing tech leads, ownership models, architecture governance, roadmap, delivery and release management, stakeholder management, technical-debt management.

**AI-native software factory and agentic SDLC:** agents for application, platform, infrastructure, test, security and reliability engineering; engineering operating model design, coding-agent workflows (Claude Code, Codex, MCP), agent harness and skill design, context optimization, task decomposition and isolation, orchestration, executable acceptance, independent AI review and human accountability.

**DevOps and Platform Engineering:** CI/CD pipelines, merge trains, GitOps, Kubernetes, containerized and virtualized test environments, disposable environments, build and cache infrastructure, reproducible artifacts, retained provenance and developer tooling.

**DevSecOps and AppSec:** supply-chain security, SAST, software composition analysis, secret scanning, container and infrastructure/configuration scanning, dependency policy, protected merge flow and security quality gates.

**SRE, monitoring and observability:** metrics, logs and tracing, alerting, SLIs/SLOs, error budgets, incident lifecycle, root-cause analysis, reliability and recovery metrics, operational readiness and capacity engineering.

**Quality Engineering and test automation:** test strategy, coverage gates, unit, integration, API regression and full-stack E2E testing, differential, property-based, mutation, fuzz and formal verification, behavioral equivalence, durability, crash/power-loss and integrity-soak testing.

**Performance and Reliability Engineering:** load and performance testing, throughput and p99 latency budgets, controlled benchmarks, CPU/NUMA qualification, performance provenance, resilience, recovery and production-critical reliability validation.

## How I work with coding agents
- **Honest division of labor:** agents write all of the code in my current engineering chapter; my work is the management and verification system around them — from decomposition and contracts to tooling, quality gates and final acceptance. Accountability stays with the human.
- **Portable harness:** one operating model across harnesses; parallel agents isolated in disposable environments.
- **Model-task fit:** model choice is the single largest factor in agent effectiveness.
- **The boundary I push:** maximum delegation without losing quality or accountability — humans keep intent, constraints and accountability, not routine implementation.

<!-- pdf-pagebreak -->

## Experience

### Chapter Lead — Rust & Agentic Engineering • NDA
*July 2025 – Present*

A Russian infrastructure software vendor (~300 people, name under NDA). Report directly to the CTO (CEO-2). Own the chapter's engineering operating model: agentic delivery, verification, tooling adoption and engineer enablement. LLM agents write all of the code; architecture, orchestration, acceptance and delivery remain under my management. One proof point: the domain product — production software-defined storage — was migrated end-to-end from C++ to Rust under this model.

Key results:
- **Software factory scope** — agents work across application, platform, infrastructure, test, security and reliability engineering; CI/CD, test automation and coverage gates, observability, incident readiness and performance/reliability budgets are governed as one delivery system.
- **400k+ lines of code in the product after the C++→Rust migration** — all of it written by agents (the Rust core: ≈1.2M lines written in the first four months, rewrites included); executable behavioral-equivalence gates and performance budgets on production-critical workloads.
- **Pinned semantic oracle** — the original C++ system frozen as an isolated golden reference; Rust behavior is checked against it by scheduled differential runs.
- **Proof-carrying acceptance** — a migration claim lands only when reference behavior, component owner, executable gate and retained artifact agree; a green CI alone proves nothing.
- **Governed agent operating model** — repository policies, isolated tasks, explicit budgets and stop conditions, independent review: architecture drift and gratuitous abstractions do not survive.
- **Tiered verification** — MR and merge-train gates; scheduled differential, property-based, mutation, fuzz and formal checks, full-stack E2E and AppSec controls; durability scenarios (reopen/replay, crash windows, power loss, raw-device, integrity soaks) with explicit confidence boundaries.
- **CI and lab platform** — GitLab fast lanes and full gates, disposable environments, shared compiler cache, exact merge-train validation; performance qualification on an isolated target: CPU/NUMA pinning, controlled I/O preflight, retained provenance, alternating Original/Rust runs, throughput and p99 latency budgets.
- **Chapter enablement** — train engineers to work with coding agents, present agentic delivery practices, and introduce systems-development improvements and supporting tools where they fit company workflows.
- **Direct agent-tooling spend** — $2.4K for the entire migration: three $200/month subscriptions for four months.

Direct agent tooling spend — against published industry cases:

| Migration | Scale and timeline | Direct agent and tooling spend |
| --- | --- | --- |
| [Government system (published study)](https://research.vu.nl/files/229574141/Cost_driven_software_migration.pdf) | 4 years; 156 + 78 person-months; 95 of 126 use cases | \* |
| [GitHub: Copilot runtime, TypeScript → Rust](https://github.blog/ai-and-ml/generative-ai/migrating-the-github-copilot-runtime-to-rust-using-copilot/) | 430K lines of source → 800K+ lines of Rust; 14.5 weeks | ~$120K — actual token bill |
| [Bun: Zig → Rust](https://bun.com/blog/bun-in-rust) | ~1M lines; up to 64 agents in parallel; full test suite green in 11 days | ~$165K — estimated at API rates |
| **This migration: production software-defined storage, C++ → Rust** | **400K+ lines in the project; core — ≈1.2M lines in the first 4 months, rewrites included** | **$2.4K — actual subscriptions (3 × 4 months × $200)** |

\* The government migration was carried out without coding agents, so direct agent spend is not applicable. Only direct tooling and token spend is compared here.

**Stack:** Rust, C++, GitLab CI/CD and merge trains, Docker, Dev Containers, sccache, Cargo/xtask, cargo-nextest, proptest, cargo-mutants, cargo-fuzz, Kani, LikeC4/MCP, Claude Code, Codex, cargo-deny, OSV-Scanner, Semgrep, Trivy, Gitleaks.

### Head of Development • Inline Group
*March 2023 – July 2025*

Created ASEZ 2.0 — an enterprise e-procurement system for a large state-owned enterprise customer (oil & gas), contract value ₽260M — and delivered it on a tight deadline: built the team from scratch, set up the engineering process, and took the product from a single planning module to twenty modules, release and production, where it runs to this day. Organization of up to 45 specialists and 5+ cross-functional teams through team and tech leads; owned technical strategy, architecture, development and infrastructure budget, TCO and cost optimization.

Key results:
- **Engineering from scratch** — service ownership, architecture review, release-readiness rules, technical decision loop; implemented Agile, Scrum and Kanban; made key hires and grew tech leads.
- **Microservices on shared infrastructure** — the monolith became about twenty domain and platform services: PostgreSQL per service, Redis, asynchronous RabbitMQ integration, forward-only schema migrations.
- **Delivery** — daily releases across dev, test and release environments, task-to-release lead time halved: GitLab CI/CD and GitOps with reproducible builds, release tags and rollbacks.
- **Quality** — API regression from 30 minutes to 5–7; observability, incident lifecycle, reliability and recovery metrics, root-cause analysis: 1–2 production defects per quarter after hardening.
- **Rust adoption** — competence transfer to the team, including developers coming from SAP; supporting people through the stack change was part of the leadership work.
- **Controlled AI adoption** — task and review templates, risk boundaries, team training, acceptance rules and quality control.

**Stack:** Rust, Actix Web, PostgreSQL, Redis, RabbitMQ, Docker, Kubernetes, GitLab CI/CD, GitOps, Grafana, Sentry, OpenAPI, SonarQube, cargo audit.

<!-- pdf-pagebreak -->

### Lead Rust Engineer • YADRO
*February 2022 – March 2023*

Product: a backup appliance (hardware and software) with deduplication. Role: tech lead of the system core.

Key results:
- **Core storage and recovery components** — development and architecture ownership.
- **Engineering practices** — planning, review, quality, CI/CD, test automation.
- **Team migration to Rust** — training and reviewing developers coming from C++, introducing practices and approaches.
- **Performance and reliability** — RocksDB and storage tuning, load testing, incident root-cause fixes.

**Stack:** Rust, RocksDB.

### Rust Developer • Kaspersky
*May 2020 – February 2022*

Developed and maintained a production voting service built on Exonum: added weighted voting, simplified the ballot flows, expanded test coverage and streamlined CI during the move to Microsoft tooling.

**Stack:** Rust, Exonum, Protobuf, Serde, Git.

### C++/Go Developer • B2Broker
*November 2018 – March 2020*

Automated broker infrastructure at a cryptocurrency broker on the MT4/MT5 APIs: built C++/Go trade copiers and a Multi Account Manager, normalized and streamed real-time trading data, and developed data-quality controls.

**Stack:** C++, Go, MSVC, CMake, Protobuf, gRPC, NATS, YAML, PostgreSQL, vcpkg, Git.

### Lead C++ Engineer • ASCON
*May 2016 – November 2018*

Developed CAD libraries for KOMPAS and shipped 3D workflow features. Introduced automated testing in C++ and Python, led the move to C++17, migrated the team from SVN to Git, and established review, planning and documentation practices.

**Stack:** C++17, MSVC, Python 3, Boost, PostgreSQL, Git, Jenkins.

### Earlier experience (2011–2016)
- Concerteza: optimized real-time C++ protocol parsing for telecom signaling analytics to about 1.5 Gbps per thread; added Python integration tests for continuous event processing.
- LiveTex: developed C++ and JavaScript components, including Node.js bindings for PostgreSQL and ZeroMQ.
- T4B: started as a C++ developer building MetaTrader plugins and a management web application.

<!-- pdf-pagebreak -->

## Education
Bauman Moscow State Technical University, Department IU7 (Software Engineering), Specialist degree (five-year, master's-equivalent), 2015.

## Languages
- Russian — native
- English — C1

## Technical skills
**Programming languages:** Rust, C++ (C++17), Python, SQL, Bash, JavaScript.

**Backend and data:** Actix Web, async Rust, PostgreSQL, Redis, RabbitMQ, RocksDB, gRPC, Protobuf, REST/OpenAPI.

**Infrastructure and delivery:** Linux, Docker, devcontainers, Kubernetes, GitLab CI/CD, GitHub Actions, GitOps, sccache, QEMU-based test labs.

**DevSecOps and AppSec:** cargo-deny, cargo-audit, OSV-Scanner, gitleaks, Semgrep, Trivy, hadolint, yamllint, shellcheck, CODEOWNERS, protected branches and merge trains, pinned toolchains and image digests.

**Quality and verification:** cargo-nextest, clippy, rustfmt, taplo, cargo-llvm-cov, proptest, cargo-mutants, cargo-fuzz, Kani, differential and end-to-end testing, load and performance testing.

**Observability and operations:** Grafana, Sentry, incident lifecycle, SRE practices.

**AI tooling:** Claude Code, Codex, MCP servers, agent skills and hooks, subagent orchestration, LLM-based code review, token and context optimization.

**Domains:** AI-assisted software development, backend, microservices, platform engineering, software-defined storage, storage and distributed systems, virtualization, private cloud, remote and distributed teams, systems modernization, enterprise platforms, CAD, fintech and trading integrations, blockchain systems, high-throughput systems.

## Outside of work
I enjoy film and poetry, play ukulele and guitar, and hike. I collect phones with physical keyboards and vinyl.
