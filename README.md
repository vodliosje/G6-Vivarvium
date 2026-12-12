# Smart Vivarium Management System — Group 6

A web app that helps reptile and amphibian owners track enclosure temperature and humidity, feeding, and maintenance, with alerts when something needs attention.

- **Jira board:** (https://cs3338-group-6.atlassian.net/)
- **Presentation video:** YOUTUBE-LINK

## Documents

| Document                                    | File                        |
| ------------------------------------------- | --------------------------- |
| README / User Manual                        | `g6_README.tex`             |
| Software Requirement Specification          | `g6_SRS.tex`                |
| Software Design Document                    | `g6_SDD.tex`                |
| Design Spec (pages, tools, Docker packages) | `g6_DesignSpec.tex`         |
| Snapshot Objectives                         | `g6_SnapshotObjectives.tex` |
| Workflow diagram                            | `/workflow/`                |
| TestRail test plan, cases, and run reports  | `/testrail/`                |

## Run it (Windows)

1. Install and open Docker Desktop.
2. In PowerShell:
   ```
   git clone YOUR-REPO-LINK
   cd smart-vivarium
   copy .env.example .env
   docker compose up --build
   ```
3. Open http://localhost:3000

![Workflow](/workflow/g6_Workflow.png)
