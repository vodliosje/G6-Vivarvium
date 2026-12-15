# Smart Vivarium Management System — Group 6

A web app that helps reptile and amphibian owners track enclosure temperature and humidity, feeding, and maintenance, with alerts when something needs attention.

- **Jira board:** https://cs3338-group-6.atlassian.net/jira/software/projects/SV/summary
- **Presentation video:** https://youtu.be/eenuyxhddy8

## Documents

| Document                                    | File                        |
| ------------------------------------------- | --------------------------- |
| README / User Manual                        | `g6-README.tex`             |
| Software Requirement Specification          | `g6-SRS.tex`                |
| Software Design Document                    | `g6-SDD.tex`                |
| Design Spec (pages, tools, Docker packages) | `g6-DesignSpec.tex`         |
| Snapshot Objectives                         | `g6-SnapshotObjectives.tex` |
| Workflow diagram                            | `workflows/`                |
| TestRail test plan, cases, and run reports  | `TestRail/`                 |

## Run it (Windows)

1. Install and open Docker Desktop.
2. In PowerShell:
   ```
   git clone https://github.com/vodliosje/G6-Vivarvium.git
   cd G6-Vivarvium
   copy .env.example .env
   docker compose up --build
   ```
3. Open http://localhost:5173

![Workflow](workflows/g6-workflow.png)
