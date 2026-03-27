# 8-Layer Runtime Verification Procedure

## Purpose

Every correction in Validation Council must be verified through all 8 layers. This document specifies exactly how to verify each layer.

---

## Layer Overview

```
┌─────────────────────────────────────────────────────────────┐
│ Layer 8: RESTART       - Data survives application restart  │
├─────────────────────────────────────────────────────────────┤
│ Layer 7: PERSISTENCE   - Data correctly saved to storage    │
├─────────────────────────────────────────────────────────────┤
│ Layer 6: SERVICE       - Business logic executes correctly  │
├─────────────────────────────────────────────────────────────┤
│ Layer 5: BACKEND       - Backend handler processes request  │
├─────────────────────────────────────────────────────────────┤
│ Layer 4: API/IPC       - Request crosses client/server      │
├─────────────────────────────────────────────────────────────┤
│ Layer 3: FRONTEND      - Frontend logic processes correctly │
├─────────────────────────────────────────────────────────────┤
│ Layer 2: EVENT         - Event handler fires correctly      │
├─────────────────────────────────────────────────────────────┤
│ Layer 1: UI            - Visual element renders correctly   │
└─────────────────────────────────────────────────────────────┘
```

---

## Layer-by-Layer Verification

### Layer 1: UI Interaction

**What to verify**: Visual element renders correctly, is interactive

**Verification method**:
1. Navigate to the affected UI element
2. Capture screenshot showing element in expected state
3. Verify element is visible and properly styled
4. If interactive: verify hover/focus states work

**Evidence required**:
- Screenshot: `screenshots/CORRECTION-XXX-L1-ui.png`
- Description: What the UI should show

**Pass criteria**:
- [ ] Element is visible
- [ ] Element has correct styling
- [ ] Element is in correct position
- [ ] Screenshot captured and saved

**Test command** (if automated):
```bash
# Playwright/Puppeteer example
await expect(page.locator('[data-testid="element"]')).toBeVisible()
await page.screenshot({ path: 'screenshots/CORRECTION-XXX-L1-ui.png' })
```

---

### Layer 2: Event Handler

**What to verify**: Event triggers and handler executes

**Verification method**:
1. Add temporary console.log or use debugger
2. Trigger the user action (click, input, etc.)
3. Verify handler function is called
4. Verify correct arguments passed to handler

**Evidence required**:
- Console output or debugger screenshot showing handler fired
- Or: passing unit test for handler

**Pass criteria**:
- [ ] Event listener is attached
- [ ] Handler function is called on trigger
- [ ] Correct event data passed to handler
- [ ] No errors thrown in handler

**Test command**:
```bash
# Unit test example
npm test -- --grep "should call handler on click"
```

**Debug command**:
```javascript
// Temporary logging (remove after verification)
console.log('[L2-VERIFY] Handler called with:', eventData)
```

---

### Layer 3: Frontend Logic

**What to verify**: Frontend state/logic updates correctly

**Verification method**:
1. Trigger the action
2. Inspect state (React DevTools, Vue DevTools, etc.)
3. Verify state changes as expected
4. Verify derived values computed correctly

**Evidence required**:
- State inspection screenshot or
- Passing unit test for state logic

**Pass criteria**:
- [ ] State updates to expected value
- [ ] Derived/computed values correct
- [ ] No stale state issues
- [ ] Re-renders happen as expected

**Test command**:
```bash
# Unit test for state logic
npm test -- --grep "should update state when"
```

---

### Layer 4: API/IPC Bridge

**What to verify**: Request sent correctly, response handled

**Verification method**:
1. Open Network tab in DevTools
2. Trigger the action
3. Verify request sent with correct method, URL, body
4. Verify response received and parsed correctly

**Evidence required**:
- Network tab screenshot showing request/response or
- Integration test passing

**Pass criteria**:
- [ ] Correct HTTP method used
- [ ] Correct endpoint called
- [ ] Request body/params correct
- [ ] Response status as expected
- [ ] Response body parsed correctly

**Test command**:
```bash
# Integration test
npm run test:integration -- --grep "API call"
```

**Debug command**:
```javascript
// Check network request
console.log('[L4-VERIFY] Request:', { method, url, body })
console.log('[L4-VERIFY] Response:', { status, data })
```

---

### Layer 5: Backend Handler

**What to verify**: Backend receives and processes request

**Verification method**:
1. Check server logs for request receipt
2. Verify handler function called
3. Verify request validation passes
4. Verify correct service methods called

**Evidence required**:
- Server log output or
- Passing backend unit test

**Pass criteria**:
- [ ] Request received by server
- [ ] Request validation passes
- [ ] Correct handler invoked
- [ ] Handler calls correct service methods

**Test command**:
```bash
# Backend unit test
npm test -- --grep "handler should"
```

**Debug command**:
```javascript
// Server-side logging
console.log('[L5-VERIFY] Handler received:', req.body)
console.log('[L5-VERIFY] Calling service:', serviceName)
```

---

### Layer 6: Service Logic

**What to verify**: Business logic executes correctly

**Verification method**:
1. Unit test the service function
2. Verify input validation
3. Verify business rules applied
4. Verify correct output returned

**Evidence required**:
- Passing service unit test
- Log output showing execution

**Pass criteria**:
- [ ] Service function called with correct args
- [ ] Business rules applied correctly
- [ ] Edge cases handled
- [ ] Correct result returned

**Test command**:
```bash
# Service unit test
npm test -- --grep "service should"
```

---

### Layer 7: Persistence

**What to verify**: Data correctly saved to storage

**Verification method**:
1. Execute the action
2. Query the database/storage directly
3. Verify data saved with correct values
4. Verify data relationships correct

**Evidence required**:
- Database query result or
- Passing persistence test

**Pass criteria**:
- [ ] Data written to correct table/collection
- [ ] All fields have correct values
- [ ] Relationships/foreign keys correct
- [ ] No orphaned records

**Test command**:
```bash
# Database verification
npm test -- --grep "should persist"

# Direct query (example)
sqlite3 db.sqlite "SELECT * FROM table WHERE id = 'xxx'"
```

---

### Layer 8: Restart Survival

**What to verify**: Data persists across application restart

**Verification method**:
1. Execute the action
2. Stop the application
3. Start the application fresh
4. Verify data is still present and correct

**Evidence required**:
- Screenshots before restart and after restart showing same data
- Or passing E2E test that includes restart

**Pass criteria**:
- [ ] Application stops cleanly
- [ ] Application restarts successfully
- [ ] Data visible after restart
- [ ] Data values match pre-restart state

**Test command**:
```bash
# E2E test with restart (example)
npm run test:e2e -- --grep "survives restart"
```

**Manual verification**:
```bash
# 1. Capture state
curl http://localhost:3000/api/data/xxx > before.json

# 2. Restart
npm run stop && npm run start

# 3. Verify state
curl http://localhost:3000/api/data/xxx > after.json
diff before.json after.json  # Should show no differences
```

---

## Verification Checklist Template

Copy this for each correction:

```markdown
## 8-Layer Verification: CORRECTION-XXX

**Defect**: [Brief description]
**Fix Applied**: [What was changed]

### Layer Verification

| Layer | Description | Status | Evidence |
|-------|-------------|--------|----------|
| L1: UI | Element renders correctly | [ ] PASS | [screenshot link] |
| L2: Event | Handler fires on trigger | [ ] PASS | [test/log link] |
| L3: Frontend | State updates correctly | [ ] PASS | [test/screenshot link] |
| L4: API/IPC | Request/response correct | [ ] PASS | [network/test link] |
| L5: Backend | Handler processes request | [ ] PASS | [log/test link] |
| L6: Service | Business logic correct | [ ] PASS | [test link] |
| L7: Persist | Data saved correctly | [ ] PASS | [query/test link] |
| L8: Restart | Data survives restart | [ ] PASS | [screenshot/test link] |

### Verification Summary

- **Layers Verified**: _/8
- **All Layers Pass**: YES / NO
- **Correction Status**: VERIFIED / NOT VERIFIED

### Evidence Files

- `screenshots/CORRECTION-XXX-L1-ui-before.png`
- `screenshots/CORRECTION-XXX-L1-ui-after.png`
- `screenshots/CORRECTION-XXX-L8-restart.png`
- Test results: [link to test output]
```

---

## Layer Applicability

Not all corrections require all 8 layers. Use this guide:

| Correction Type | Required Layers |
|-----------------|-----------------|
| UI-only (styling, layout) | L1 only |
| Frontend logic | L1, L2, L3 |
| API integration | L1-L5 |
| Data persistence | L1-L7 |
| Full stack with persistence | ALL 8 layers |

**Rule**: When in doubt, verify more layers, not fewer.

---

## Quick Reference

```
L1: UI       → Screenshot shows correct rendering
L2: Event    → Handler called on trigger
L3: Frontend → State updates correctly
L4: API      → Request sent, response received
L5: Backend  → Handler processes request
L6: Service  → Business logic executes
L7: Persist  → Data saved to storage
L8: Restart  → Data survives restart

MINIMUM: Verify applicable layers based on correction type
REQUIRED: All corrections must document which layers verified
EVIDENCE: Screenshots, test results, or logs for each layer
```
