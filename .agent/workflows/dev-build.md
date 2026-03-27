---
description: Verify build succeeds with evidence artifact
skills_required:
  - build-verification
  - test-patterns
  - evidence-capture
  - clean-code
  - rarv-cycle
---

# Development Build Verification Workflow

> Trigger: `/dev-build`

---

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4.5
> Apply RARV cycle, session protocols per `.agent/rules/council-development.md`

## Description

Runs build and captures evidence before any AIOU can be marked complete. **This workflow provides external proof that the code compiles and works.**

## Why This Workflow Exists

AI agents often claim code is "complete" without actually verifying it builds or runs. This workflow enforces:
1. Actual build execution (not just "I think it works")
2. Evidence capture via artifacts
3. Blocking incomplete work from progressing

## Pre-Conditions

- Project must have a build system configured
- Working directory should be the project root
- Code changes should be saved to files

## Steps

### Step 1: Identify Build System

Detect the project's build system:

```bash
# Check for common build systems
ls package.json 2>/dev/null && echo "Node.js project"
ls Cargo.toml 2>/dev/null && echo "Rust project"
ls go.mod 2>/dev/null && echo "Go project"
ls pom.xml 2>/dev/null && echo "Maven project"
ls build.gradle* 2>/dev/null && echo "Gradle project"
ls Makefile 2>/dev/null && echo "Make project"
ls pyproject.toml setup.py 2>/dev/null && echo "Python project"
```

### Step 2: Run Build

```bash
npm run build 2>&1 || yarn build 2>&1 || pnpm build 2>&1
```

**TypeScript (type check only):**
```bash
npx tsc --noEmit 2>&1
```

**Rust:**
```bash
cargo build 2>&1
```

**Go:**
```bash
go build ./... 2>&1
```

**Python:**
```bash
python -m py_compile *.py 2>&1 || python -m compileall . 2>&1
```

### Step 3: Capture Build Output

### Verification
- Build completed without errors
- Output artifacts generated (if applicable)

### Evidence
[Screenshot of terminal if available]
```

**If build FAILS:**

Generate **Build Failure Artifact**:
Use **Display Template** from `council-development.md` to show: Build Verification: FAILED
[Full error output]
```

### Error Analysis
- **Error Type**: [Syntax/Type/Dependency/Configuration]
- **Location**: [file:line if identifiable]
- **Root Cause**: [analysis]

### Recommended Fix
[Specific steps to fix the error]

### AIOU Status
**AIOU CANNOT be marked complete until build passes.**
```

### Step 4: Run Type Check (if applicable)

For TypeScript/typed languages:

```bash
# TypeScript
npx tsc --noEmit 2>&1

# Python with mypy
mypy . 2>&1 || echo "mypy not installed"

# Go (built into build)
go vet ./... 2>&1
```

Generate **Type Check Artifact** if errors found.

### Step 5: Run Quick Tests

Execute fast tests to verify basic functionality:

```bash
# Node.js
npm test -- --bail --findRelatedTests [changed files] 2>&1

# Or run all tests with timeout
timeout 120 npm test 2>&1
```

### Step 6: Update State

/dev-build                    # Run build verification
/dev-build aiou=AIOU-042      # Verify specific AIOU's changes
/dev-build full               # Full build + all tests
```

## Integration with AIOU Completion

Before marking ANY AIOU complete:
1. Run `/dev-build`
2. Verify Build Artifact shows SUCCESS
3. Only then update project-context.md

**AIOU without successful Build Artifact = NOT COMPLETE**
