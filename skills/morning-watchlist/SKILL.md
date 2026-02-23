---
name: morning-watchlist
description: Sequential morning analysis of all watchlist tickers. Pulls fresh data, compares to prior snapshots, re-scores rubric, updates research files and watchlist.yml.
version: 1.0.0
author: Tyler's Investment Lab
---

# Morning Watchlist Analysis

Run a deep morning review of every ticker in `watchlist.yml`. This is a sequential, interactive workflow — one ticker at a time so Q can review and steer.

## Workflow

### Step 0: Load Watchlist

Read `watchlist.yml` from the project root to get all tickers, prior scores, and metadata.

```
tickers = load watchlist.yml
today = YYYY-MM-DD
```

### Step 1: Per-Ticker Deep Analysis (Sequential)

For EACH ticker in the watchlist, do the following **one at a time**:

#### 1A. Gather Fresh Market Data

Use the CLI market data tools to pull current data:

```bash
quote [TICKER]
stock [TICKER]
dcf-inputs [TICKER]
technicals [TICKER]
macd [TICKER]
earnings [TICKER]
```

#### 1B. Load Prior Snapshot

Read the most recent file from `research/[TICKER]/` to get the prior analysis baseline (rubric score, DCF/EV ratio, thesis, key metrics).

#### 1C. Run Web Research

Search for breaking news, earnings updates, retention data, competitive developments:

- `"[TICKER] [company name] earnings 2026"`
- `"[TICKER] [company name] news this week"`
- `"[company name] customer retention net revenue retention"`
- `"[company name] AI strategy product launch"`

#### 1D. Re-Score Rubric

Using the investment-research skill's rubric framework (100-point scale), re-score the company noting what changed since the prior snapshot. Key sections:

- **A: Moat Assessment** (30 pts) — any moat erosion or strengthening?
- **B: Revenue Quality** (20 pts) — retention metrics, growth trajectory
- **C: Unit Economics** (20 pts) — margins, FCF, operating leverage
- **D: Risk Assessment** (15 pts) — new risks or mitigants?
- **E: Growth & Catalysts** (15 pts) — pipeline, upcoming events

#### 1E. Re-Run DCF / Intrinsic Value

Update the DCF model with fresh inputs:
- Current EV, LTM FCF, FCF margin, revenue growth
- Bull/Base/Bear scenarios
- New DCF/EV ratio and margin of safety

#### 1F. Save Updated Snapshot

Write the full updated analysis to `research/[TICKER]/[today].md` following the same format as prior snapshots.

#### 1G. Present Delta Summary to Q

Show Q a concise comparison:

```
## [TICKER] — Morning Update ([today])

| Metric | Prior | Current | Delta |
|--------|-------|---------|-------|
| Price | $X | $Y | +/-% |
| Rubric Score | X/100 | Y/100 | +/-N |
| DCF/EV Ratio | X.XX | Y.XX | +/-X.XX |
| RSI | X | Y | |
| MACD Signal | X | Y | |
| Margin of Safety | X% | Y% | |

**Key Changes:** [What moved and why]
**Thesis Impact:** [Unchanged / Strengthened / Weakened]
**Action:** [Hold / Add if below $X / Watch]
```

Wait for Q to acknowledge before moving to the next ticker.

### Step 2: Update watchlist.yml

After all tickers are reviewed, update `watchlist.yml` with:
- Latest rubric scores
- Latest DCF/EV ratios
- Any thesis changes Q approved
- Any tier changes

### Step 3: Morning Summary

Generate a portfolio-level morning summary:

```
## Morning Watchlist Summary — [today]

### Portfolio Overview
| Ticker | Score | DCF/EV | MoS | Signal | Action |
|--------|-------|--------|-----|--------|--------|
| ... | | | | | |

### Key Alerts
- [Any stocks hitting add-below thresholds]
- [Any significant technical signals]
- [Any breaking news requiring attention]

### Market Context
- [Broad market conditions affecting the watchlist]
```

## Important Notes

- This is NOT automated trading advice — it's research preparation
- Always wait for Q between tickers — the sequential flow is intentional
- If a ticker needs deeper investigation, pause and do it before moving on
- Use the investment-research skill's rubric for consistent scoring
- Reference existing snapshots to ensure apples-to-apples comparison
