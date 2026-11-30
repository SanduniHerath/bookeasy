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
