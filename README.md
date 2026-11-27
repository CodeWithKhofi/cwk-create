# CWK Create (`cwk-create`)

**CWK Create** is an open-source Bash command-line scaffolding tool that automates the initialization of structured web and backend development projects, directory layouts, and Git repositories.

---

## 🎯 Why It Exists
Repetitive project setup slows down prototyping and leads to inconsistent folder structures. `cwk-create` standardizes project bootstrapping from the terminal in seconds—generating clean directory hierarchies, starter files, and an initialized Git repository automatically.

---

## 🏗️ Project Structure

```text
cwk-create/
├── examples/       # Sample scaffolded project outputs
├── create.sh       # Core interactive Bash CLI scaffolding script
├── ROADMAP.md      # Versioned feature milestones (v0.1 – v1.0)
├── LICENSE         # Open-source license
└── README.md

```
## ⚡ Current Capabilities (v0.1)

* **Interactive CLI Prompting:** Prompts for a project name and provisions a dedicated workspace directory.

* **Automated Directory & File Scaffolding:** Generates `assets/`, `css/style.css`, `js/script.js`, and `index.html` cleanly.

* **Automated Git Initialization:** Runs `git init` inside the newly created project directory with exit-code verification (`$?`).

## 🚀 Usage

1. **Clone the repository:**

   ```bash
   git clone https://github.com/CodeWithKhofi/cwk-create.git
   cd cwk-create
   ```

2. **Make the script executable:**

   ```bash
   chmod +x create.sh
   ```

3. **Run the CLI tool:**

   ```bash
   ./create.sh
   ```

## 🔐 Planned CLI Hardening

* **Input Validation & Path Sanitization:** Enforce strict regex validation on `project_name` to prevent empty names, whitespace bugs, or accidental path traversal (`../`).

* **Strict Shell Execution:** Add `set -euo pipefail` and non-interactive CLI flags (`./create.sh --name myapp --template django`) for CI/scripted usage.
