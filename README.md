# 🚀 CodeForge AI
### Automated Coding Task Generation and Evaluation Platform

**Innodata AI Hackathon | Track 1 – Coding Task Factory**

> Transforming open-source repositories into realistic, testable AI coding challenges through automated task generation and evaluation.

---

## 📌 About the Project

CodeForge AI is a proposed AI-powered platform designed to automate the generation and evaluation of software engineering tasks from open-source repositories.

Instead of manually creating individual coding challenges, CodeForge AI aims to analyze an existing software repository, identify opportunities for new feature development, and generate five distinct feature-development task packages.

Each task package is designed to contain clear instructions, a reference implementation, feature-specific tests, regression tests, and a Docker-based execution environment.

The platform integrates with the Harbor evaluation framework to support reproducible testing and objective evaluation of AI coding capabilities.

## 🎯 Problem Statement

Creating high-quality AI coding benchmarks manually is time-consuming and difficult to scale.

Existing challenges include:

- Limited diversity in manually created coding tasks.
- Difficulty maintaining realistic repository-level requirements.
- Lack of consistent automated validation.
- Risk of existing functionality breaking during feature development.
- Difficulty reproducing evaluation results across environments.

## 💡 Proposed Solution

CodeForge AI aims to automate the complete coding task creation workflow.

**Core workflow:**

1. Select an approved open-source repository.
2. Identify and verify a stable starting commit.
3. Analyze the repository structure and existing tests.
4. Identify new feature-development opportunities.
5. Generate five substantively different tasks.
6. Create reference implementations and feature tests.
7. Package tasks in the Harbor-compatible format.
8. Validate using NOP and Oracle agents.
9. Generate evaluation reports.

## ✨ Key Features

- **Repository Analysis:** Analyze source code, project structure, and existing tests.
- **Automated Task Generation:** Generate five distinct feature-development requirements.
- **Reference Implementation:** Produce solution patches for generated tasks.
- **Automated Test Generation:** Create feature tests and regression test configurations.
- **Harbor Integration:** Support standardized task validation.
- **Docker Execution:** Execute tasks in isolated environments.
- **Evaluation Reports:** Record test results, rewards, and execution status.

## 🏗️ System Architecture

```text
       Open-Source Repository
                 |
                 v
        Repository Analyzer
                 |
                 v
        Base Commit Verification
                 |
                 v
        AI Task Generation Engine
                 |
          +------+------+ 
          |      |      |
          v      v      v
        Task 1  Task 2  Task 5
          |      |      |
          +------+------+ 
                 |
                 v
       Reference Solution Generator
                 |
                 v
        Automated Test Generator
                 |
                 v
        Harbor Task Package Builder
                 |
                 v
          Docker Environment
                 |
                 v
          Harbor Validation
                 |
          +------+------+
          |             |
          v             v
         NOP          ORACLE
          |             |
          +------+------+
                 |
                 v
         Evaluation Reports
```

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Python | Pipeline implementation |
| Git | Repository and commit management |
| GitHub | Source code management |
| Docker | Isolated execution environments |
| Harbor 0.25.x | Task evaluation framework |
| pytest | Python repository testing |
| Claude API | AI-assisted task generation |
| JSON / TOML | Task metadata and evaluation configuration |

## 📂 Repository Structure

```text
CodeForge/
│
├── click-baseline/
│   ├── instruction.md
│   ├── task.toml
│   ├── environment/
│   ├── solution/
│   └── tests/
│
└── README.md
```

The `click-baseline` directory contains the initial Click repository baseline task package.

Additional modules for automated task generation, reference solution generation, validation orchestration, and reporting are planned as the project develops.

## 🚀 Getting Started

### Prerequisites

- Python 3.12 or newer
- Git
- Docker Desktop
- Harbor 0.25.x
- Windows, Linux, or macOS

### 1. Clone the repository

```bash
git clone https://github.com/jyotirleha-ship-it/CodeForge.git
```

### 2. Navigate to the project

```bash
cd CodeForge
```

### 3. Create a virtual environment

Windows PowerShell:

```powershell
py -3.14 -m venv .venv
```

### 4. Activate the environment

```powershell
.\.venv\Scripts\Activate.ps1
```

### 5. Upgrade pip

```powershell
python -m pip install --upgrade pip
```

### 6. Install Harbor

```powershell
python -m pip install "harbor==0.25.*"
```

### 7. Verify installation

```powershell
harbor --version
docker --version
```

Ensure Docker Desktop is running before executing Harbor tasks.

## 🧪 Validation

CodeForge AI follows the Harbor validation approach.

### Baseline Validation – NOP

The NOP agent leaves the repository unchanged.

```bash
harbor run -p ./click-baseline -a nop -k 1 -o ./results/nop --no-delete -y
```

Expected behavior:
- New feature tests should fail.
- Existing regression tests should pass.
- Expected reward: 0.0.

### Reference Solution Validation – Oracle

The Oracle agent applies the reference implementation.

```bash
harbor run -p ./click-baseline -a oracle -k 1 -o ./results/oracle --no-delete -y
```

Expected behavior:
- Feature tests should pass.
- Existing regression tests should pass.
- Expected reward: 1.0.

*These are expected validation outcomes. Actual results will be documented after execution.*

## 📊 Project Deliverables

The intended final project deliverables include:

- Runnable source code.
- Five distinct generated feature-development task packages.
- Harbor-compatible task environments.
- Reference implementations.
- Automated test suites.
- NOP and Oracle validation logs.
- Technical documentation.
- End-to-end demonstration video.

## 🔮 Future Enhancements

- Support for all three approved starter repositories.
- Intelligent task diversity verification.
- Automated feature novelty detection.
- Interactive task generation dashboard.
- Advanced evaluation analytics.
- Historical model performance comparison.
- Automated report generation.

## 🏆 Hackathon Information

**Event:** Innodata AI Hackathon

**Selected Track:** Coding Task Factory

**Project:** CodeForge AI

**Objective:** Build a repeatable automated pipeline for generating and evaluating realistic software feature-development tasks.

## 👩‍💻 Team

**Team Name:** To be updated

**Team Leader:** To be updated

**Team Members:** To be updated

## 📄 License

This project is intended for educational, research, and hackathon development purposes. Repository and dependency licenses must be respected.

---

⭐ If you find this project interesting, consider giving the repository a star!

**CodeForge AI – Making AI Coding Evaluation More Scalable, Reliable, and Reproducible.**
