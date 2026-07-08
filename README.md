# Performance & Scale Test Planner — Cursor Skill

A [Cursor](https://www.cursor.com/) agent skill that generates structured performance and scale test plans through an interactive workflow.

## What it does

When you ask the agent to create a test plan, this skill will:

1. Scaffold a test plan with all required sections (Summary, Overview, Measurements, Workload, Configuration, Test Phases, Concerns, Resources).
2. Read your Jira epic and any provided docs/code to populate the plan.
3. Interview you (via the **grill-me** skill) to resolve every ambiguity before finalizing.
4. Produce a complete, structured test plan as a Markdown file.

## Setup

Clone this repo inside your project and run the setup script:

```bash
cd your-project
git clone <repo-url> test-planner-skill
bash test-planner-skill/setup.sh
```

The script will:
- Create `.cursor/skills/test-planner/` and copy the skill into it.
- Create an empty `reference-tests-plans/` folder for your reference plan.
- Clone the [grilling skill](https://github.com/mattpocock/skills/blob/main/skills/productivity/grilling/SKILL.md) by [Matt Pocock](https://github.com/mattpocock/skills) into `.cursor/skills/grill-me/`.

After setup your project will look like this:

```
your-project/
└── .cursor/
    └── skills/
        ├── test-planner/
        │   ├── SKILL.md
        │   └── reference-tests-plans/
        │       └── <your-reference-plan>.md   ← you add this
        └── grill-me/
            └── SKILL.md
```

You can safely delete the cloned `test-planner-skill/` folder after running the script.

### Add a reference test plan

Place at least one example test plan inside `.cursor/skills/test-planner/reference-tests-plans/`.
This reference teaches the agent the expected depth, formatting, and structure.
The agent will study it but never copy it verbatim.

### (Optional) Customize the skill

You may want to edit `.cursor/skills/test-planner/SKILL.md` to:

- Update the **Context** section to reflect your team and domain.
- Adjust the required test plan sections to match your organization's format.
- Modify the **Writing Guidelines** to enforce your team's conventions.

## Usage

Open Cursor's agent chat and ask it to create a test plan:

> "Create a performance test plan for [component name]"

The agent will walk you through the full workflow: reading your inputs, scaffolding the plan, and grilling you on every open question.

## Folder structure produced

Each test plan the agent creates follows this structure:

```
your-project/
└── <component>/
    └── test-plan/
        ├── <Component> Performance & Scale Test Plan.md
        └── stories/
            ├── story-1.md
            ├── story-2.md
            └── ...
```
