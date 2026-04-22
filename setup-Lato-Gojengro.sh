#!/bin/bash

# ─────────────────────────────────────────
# setup-Lato-Gojengro.sh
# Run this INSIDE your cloned Lato-Gojengro/ folder
# ─────────────────────────────────────────

TODAY=$(date +%Y-%m-%d)
MONTH=$(date +%Y-%m)

echo "🌐 Scaffolding Lato-Gojengro (public repo)..."

# Python
mkdir -p python/exercises
cat > python/README.md << INNER
# Python Learning Log

Tracking my Python journey — exercises, concepts, and projects.

## Focus Areas
- Core language depth (data structures, generators, comprehensions)
- Data engineering libraries (pandas, SQLAlchemy, etc.)
- Scripting and automation

## Log

| Date | Topic | File |
|------|-------|------|
|      |       |      |
INNER

cat > python/exercises/hello.py << INNER
# ${TODAY} — First entry
# Topic: Getting started

print("Lato-Gojengro initialized.")
INNER

# Systems Language (Go)
mkdir -p systems-lang/go/exercises
cat > systems-lang/README.md << INNER
# Systems Language Log

Studying **Go** to understand concurrency, memory layout, and backend infrastructure.

> Why Go? It's widely used in data infrastructure tooling (Kubernetes, InfluxDB, etc.)
> and teaches concurrency models cleanly without the full complexity of Rust.

## Concepts I'm Tracking
- Goroutines and channels
- Pointers and memory layout
- Interfaces and type systems
- Concurrency patterns

## Log

| Date | Topic | File |
|------|-------|------|
|      |       |      |
INNER

cat > systems-lang/go/exercises/hello.go << INNER
// ${TODAY} — First entry
package main

import "fmt"

func main() {
    fmt.Println("Lato-Gojengro initialized.")
}
INNER

# Books
mkdir -p books/academic
cat > books/README.md << INNER
# Books

Notes and summaries from books I'm reading publicly.

## Currently Reading
-

## Completed
-
INNER

cat > books/academic/template.md << INNER
# Book: [Title]
**Author:**
**Domain:** <!-- Data Engineering / CS / Math / etc. -->
**Started:**

## Why This Book
-

## Chapter Notes

### Chapter 1 — [Title]
-

## Key Takeaways
-

## Concepts That Connected to Other Things I Know
-
INNER

# Projects
mkdir -p projects
cat > projects/README.md << INNER
# Projects

## Active
| Project | Description | Repo | Status |
|---------|-------------|------|--------|
| MealMate | Android meal planning app (Java) | [github.com/Kamal-Khadka101/MealMate](https://github.com/Kamal-Khadka101/MealMate) | Active |

## Planned
-
INNER

# YouTube — Study With Me sessions
mkdir -p youtube
cat > youtube/README.md << INNER
# YouTube — Study With Me Sessions

Links to my live study sessions on YouTube.
No scripts — just real study time, logged here so there is a record.

## Format
| Date | Title / Topic | Duration | Link |
|------|--------------|----------|------|
|      |              |          |      |

## Notes
- These are live "study with me" sessions, not tutorials
- I log them here after each session with the YouTube link and a short note on what I studied
INNER

# Daily log
mkdir -p log
cat > log/${MONTH}.md << INNER
# Lato-Gojengro Log — ${MONTH}

## ${TODAY}
**What I worked on:**
-

**What I learned:**
-

**Blockers / Questions:**
-

---
INNER

# .gitignore
cat > .gitignore << INNER
.DS_Store
__pycache__/
*.pyc
*.pyo
.env
*.swp
node_modules/
INNER

echo ""
echo "✅ Lato-Gojengro scaffold complete!"
echo "   Folders: python/, systems-lang/, books/, projects/, youtube/, log/"
echo "   Next: git add . && git commit -m '${TODAY}: initial scaffold'"
