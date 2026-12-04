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

## Phase 1: Planning and Design (Week 2, in progress)

### What I built
- Interviewed the owner of an indoor stadium and wrote up the [field research](research/field-research.md), along with the [interview notes](research/interview-notes.md).
- Wrote 30 [user stories](requirements/user-stories.md) for the MVP, grouped into 9 epics, with acceptance criteria for every Must and Should story.

### What I learned
- **User stories:** a user story describes a feature from the user's point of view: *As a [role], I want [goal], so that [reason].* The "so that" part explains why the feature matters, which keeps me focused on real problems rather than features for their own sake.
- **Acceptance criteria:** these are the conditions a story must meet to count as done, written as *Given [situation], When [action], Then [result].* They make a story testable. Later, each criterion can become an automated test.
- **MoSCoW prioritisation:** sort features into **M**ust have, **S**hould have, **C**ould have and **W**on't have (for now). My MVP has 21 Must stories, 8 Should and 1 Could, and the "Not in the MVP" list keeps the scope under control.
- **Linking stories to research:** each story traces back to a real problem from the interview: no-shows, phone-only booking, or having no digital record. For example, "Add a phone booking" (US-19) exists because customers are used to calling.
- **Epics:** an epic is a group of related stories, such as Booking or Payments. Epics make a long list of stories easier to plan and to track on the project board.
- **GitHub Flow:** for a solo project, short-lived branches merged into `main` through pull requests are enough. A separate `develop` branch adds extra steps without any benefit here.

### Problems I faced and how I solved them
- **Problem:** I only had time for one owner interview, which felt like too little research.
  **Solution:** I documented only what I really learned and added desk research from published sources. I listed the rest as assumptions to check in follow-up interviews. Being honest about the limits is more professional than inventing data.
- **Problem:** I wasn't sure whether I needed a `develop` branch as well as `main`.
  **Solution:** I chose GitHub Flow. Each task gets its own branch, and the pull request description includes "Closes #N" so the issue closes automatically when the PR is merged.

### Links
- [User stories, Atlassian](https://www.atlassian.com/agile/project-management/user-stories)
- [MoSCoW method](https://en.wikipedia.org/wiki/MoSCoW_method)
- [GitHub Flow](https://docs.github.com/en/get-started/using-github/github-flow)
