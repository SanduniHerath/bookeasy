# Learning Log

A record of what I build, what I learn and the problems I solve while building BookEasy. I update it at the end of every step.

<!--
How to write an entry:
- Keep it short and in your own words. Bullet points are fine.
- "What I learned" = concepts you can now explain to someone else.
- "Problems" = the error or confusion, then exactly how you fixed it.
  These become your interview answers and LinkedIn post ideas.
- Add a new "## Phase X" section when you start each phase.
-->

## Phase 0: Setup (Week 1)

### What I built
- Created the `bookeasy` repository on GitHub with an MIT license.
- Set up a monorepo structure with one folder per part of the system: `backend`, `web`, `ai-service`, `mobile`, `e2e-tests`, `infra` and `docs`.
- Added a `.gitignore` that covers Java, Node.js, Python, Flutter, Terraform, IDE files and secrets.
- Wrote a README that explains the problem, the solution, the planned architecture, the tech stack and the roadmap.
- Installed Java 21 (Eclipse Temurin LTS) for the backend.

### What I learned
- **Git basics:** a commit is a saved snapshot of my changes, a branch is a separate line of work, and a pull request is how a branch is reviewed and merged into `main`.
- **Professional workflow:** keep `main` working at all times, build each feature on its own branch, and merge it through a pull request.
- **Conventional Commits:** start commit messages with a type such as `feat:`, `fix:`, `docs:`, `test:` or `chore:` so the history is easy to read.
- **How the web works:** a client (browser or mobile app) sends an HTTP request to a server, and the server sends back a response, usually as JSON.
- **HTTP methods and status codes:** GET reads, POST creates, PUT updates and DELETE removes. 200 means OK, 201 created, 400 bad request, 401 not logged in, 404 not found and 500 server error.
- **Why `.gitkeep`:** Git does not track empty folders, so an empty placeholder file keeps them in the repository.
- **Why `.gitignore` matters:** it stops secrets such as `.env` files, and generated folders such as `node_modules` and `target`, from being uploaded to GitHub.
- **Docker basics:** an image is a read-only package (like a recipe) and a container is a running copy of it (like the dish). Images are downloaded from Docker Hub, and Docker Desktop runs the Docker engine on Windows.
- **How `docker run` works:** the Docker client sends my command to the Docker daemon, the daemon pulls the image if it isn't on my laptop yet, creates a container from it and sends the output back to my terminal.
- **LTS versions:** Long-Term Support releases like Java 21 get updates for years, so companies and hosting platforms use them. Short-term releases like Java 24 lose support after about six months.

### Problems I faced and how I solved them
- **Problem:** I had Java 24 installed, but Java 24 is a short-term release whose support has ended.
  **Solution:** I installed Java 21 LTS from adoptium.net and checked it with `java -version`.
- **Problem:** GitHub showed a banner for a new GitHub Copilot desktop app, and I wasn't sure if I needed it.
  **Solution:** I decided not to use it for now. An AI agent that writes code for me would get in the way of learning. I will use Copilot only to explain code and errors.
- **Problem:** `docker run hello-world` failed with "failed to connect to the docker API".
  **Solution:** The Docker engine (the daemon inside Docker Desktop) was not running, so the `docker` command had nothing to connect to. I opened Docker Desktop, waited for "Engine running", and `docker run hello-world` printed "Hello from Docker!".

### Links
- [GitHub Skills](https://skills.github.com)
- [Conventional Commits](https://www.conventionalcommits.org)
- [Eclipse Temurin (Java 21)](https://adoptium.net)
- [Docker Get Started](https://docs.docker.com/get-started/)

---

## Phase 1: Planning and Design (Week 2)

### What I built
- Interviewed the owner of an indoor stadium and wrote up the [field research](research/field-research.md), along with the [interview notes](research/interview-notes.md).
- Wrote 30 [user stories](requirements/user-stories.md) for the MVP, grouped into 9 epics, with acceptance criteria for every Must and Should story.
- Designed the [database](database/README.md): an ERD with 10 tables, written in DBML, and a README explaining each design decision.
- Documented the [architecture](architecture/README.md) with Mermaid diagrams: a system context diagram, a container diagram and a sequence diagram of the booking flow.
- Created [wireframes](wireframes/README.md) for the 6 main screens, mobile-first, with notes that link each part of a screen to a user story.
- Wrote my first Architecture Decision Record, [ADR-001: Use PostgreSQL](adr/001-use-postgresql.md).

### What I learned
**Requirements**
- **User stories:** a user story describes a feature from the user's point of view: *As a [role], I want [goal], so that [reason].* The "so that" part explains why the feature matters, which keeps me focused on real problems rather than features for their own sake.
- **Acceptance criteria:** these are the conditions a story must meet to count as done, written as *Given [situation], When [action], Then [result].* They make a story testable. Later, each criterion can become an automated test.
- **MoSCoW prioritisation:** sort features into **M**ust have, **S**hould have, **C**ould have and **W**on't have (for now). My MVP has 21 Must stories, 8 Should and 1 Could, and the "Not in the MVP" list keeps the scope under control.
- **Linking stories to research:** each story traces back to a real problem from the interview: no-shows, phone-only booking, or having no digital record. For example, "Add a phone booking" (US-19) exists because customers are used to calling.
- **Epics:** an epic is a group of related stories, such as Booking or Payments. Epics make a long list of stories easier to plan and to track on the project board.
- **GitHub Flow:** for a solo project, short-lived branches merged into `main` through pull requests are enough. A separate `develop` branch adds extra steps without any benefit here.

**Database design**
- **ERD basics:** a primary key identifies each row, and a foreign key points to another table's primary key. One-to-many relationships (one court has many bookings) need a foreign key. Many-to-many relationships need a junction table.
- **Finding tables from stories:** the nouns in the user stories (business, court, customer, booking, payment) become the tables, and the acceptance criteria decide the columns.
- **A generic model:** a single `resources` table, with a JSONB `attributes` column, works for courts now and for stylists or service bays later.
- **Preventing double bookings in the database:** a PostgreSQL exclusion constraint on `resource_id` and a `tstzrange` time range rejects overlapping bookings, even when two requests arrive at the same moment. Checking in application code alone cannot guarantee this.
- **Choosing data types:** `numeric` for money, because `float` causes rounding errors; `timestamptz` for times; and UUIDs for IDs, so they cannot be guessed.
- **Copying values that must not change:** each booking stores the price at the time of booking, so a later price change does not affect it.

**Architecture**
- **C4 model:** describe a system at different zoom levels. The context diagram shows the system and the people and services around it. The container diagram shows the separately running parts inside it.
- **How parts communicate:** REST for request and response, WebSockets when the server needs to push live updates, webhooks when an outside service (PayHere) needs to tell my API something, and scheduled jobs for work that runs on a timer.
- **Modular monolith vs microservices:** microservices add network calls, deployments and debugging cost that only pay off with many teams. One well-organised backend, plus one separate Python service for AI, is the right size for this project.
- **Trusting the server, not the browser:** a payment is only confirmed when PayHere's webhook reaches the backend and its signature is checked.

**Design and documentation**
- **Wireframes:** low-fidelity sketches decide what goes on each screen before any code is written. Moving a box in a sketch is much cheaper than moving it in code.
- **Mobile-first:** most customers will open booking links from WhatsApp on a phone, so every screen is designed for a phone first.
- **Diagrams as code:** DBML and Mermaid diagrams are text, so Git can show what changed and GitHub draws them automatically.
- **Architecture Decision Records:** a short record of one decision, the options considered and the trade-offs. Accepted ADRs are never rewritten. A new ADR supersedes an old one.
- **Scope decisions:** design for what the MVP needs now. The `services` table was moved to the salon module because courts do not need it, and the change was recorded in the issue.

### Problems I faced and how I solved them
- **Problem:** I only had time for one owner interview, which felt like too little research.
  **Solution:** I documented only what I really learned and added desk research from published sources. I listed the rest as assumptions to check in follow-up interviews. Being honest about the limits is more professional than inventing data.
- **Problem:** I wasn't sure whether I needed a `develop` branch as well as `main`.
  **Solution:** I chose GitHub Flow. Each task gets its own branch, and the pull request description includes "Closes #N" so the issue closes automatically when the PR is merged.
- **Problem:** I edited the learning log while I was still on a branch that had already been merged, so the change was not part of any pull request.
  **Solution:** I switched to `main`, pulled the latest changes and created a new branch. Git carried my uncommitted change to the new branch. Now I always start a new task from an up-to-date `main`.
- **Problem:** The ERD issue listed a `services` table, but courts are priced per court, so the MVP did not need it.
  **Solution:** I left it out, crossed it out in the issue and added a comment explaining that it moves to the salon module. Recording why a plan changed is better than silently skipping it.
- **Problem:** I could not preview the Mermaid diagrams in my editor.
  **Solution:** I checked them in the Mermaid Live Editor and in the pull request's file view on GitHub, which draws Mermaid diagrams automatically.
- **Problem:** I am not a designer, and drawing every screen from scratch would have taken a long time.
  **Solution:** I created the wireframes with AI assistance, based on my user stories, and checked each screen against the acceptance criteria. I say openly that I used AI, and I make sure I can explain every design decision myself.

### Links
- [User stories, Atlassian](https://www.atlassian.com/agile/project-management/user-stories)
- [MoSCoW method](https://en.wikipedia.org/wiki/MoSCoW_method)
- [GitHub Flow](https://docs.github.com/en/get-started/using-github/github-flow)
- [DBML and dbdiagram.io](https://dbml.dbdiagram.io/docs/)
- [PostgreSQL exclusion constraints](https://www.postgresql.org/docs/current/ddl-constraints.html#DDL-CONSTRAINTS-EXCLUSION)
- [The C4 model](https://c4model.com)
- [Mermaid](https://mermaid.js.org)
- [Architecture Decision Records](https://adr.github.io)
