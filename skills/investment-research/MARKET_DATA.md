# Real-Time Market Data CLI Tools

This document describes the CLI tools available for fetching real-time market data during investment research. These tools provide faster, more reliable data than web searches for price and valuation metrics.

## Installation

**Tools are bundled with this skill** in the `bin/` directory.

**Option A: Use full paths (no setup required)**
```bash
~/.claude/skills/investment-research/bin/quote [TICKER1] [TICKER2]
~/.claude/skills/investment-research/bin/stock [TICKER]
```

**Option B: Add to PATH for convenience**
Add this line to your `~/.zshrc` or `~/.bashrc`:
```bash
export PATH="$HOME/.claude/skills/investment-research/bin:$PATH"
```

Then reload your shell or run `source ~/.zshrc`.

**Dependencies:** Python 3 with `yfinance` package (`pip install yfinance`).

---

## Quick Reference

| Command | Purpose | Example |
|---------|---------|---------|
| `quote` | Fast price quotes | `quote [TICKER1] [TICKER2] [TICKER3]` |
| `stock` | Detailed fundamentals | `stock [TICKER]` |
| `market` | Market/sector overview | `market` |
| `screen` | Investment screen (batch) | `screen [TICKER1] [TICKER2] [TICKER3]` |
| `dcf-inputs` | DCF model inputs | `dcf-inputs [TICKER]` |
| `comps` | Side-by-side comparison | `comps [TICKER1] [TICKER2]` |
| `macd` | MACD crossover signals | `macd [TICKER1] [TICKER2]` |
| `technicals` | RSI, SMA, Bollinger | `technicals [TICKER1] [TICKER2]` |
| `earnings` | Earnings calendar | `earnings [TICKER1] [TICKER2]` |
| `insiders` | Insider transactions | `insiders [TICKER]` |
| `holders` | Institutional ownership | `holders [TICKER]` |

---

## Available Tools

### 1. `quote` — Fast Price Quotes

**Usage:** `quote SYMBOL [SYMBOL ...]`

**Returns:** Current price, daily change, change percentage

**Example:**
```bash
quote [TICKER1] [TICKER2] [TICKER3]
```

**Output:**
```
[TICKER1]   $    269.48  ▲ +0.22 (+0.08%)
[TICKER2]   $    180.34  ▲ +1.07 (+0.60%)
[TICKER3]   $    339.71  ▼ -2.29 (-0.67%)
```

**Use For:**
- Quick price checks before deep dive
- Comparing multiple candidates in a tranche
- Verifying current valuation context
- Checking if a stock has moved significantly

### 2. `stock` — Detailed Fundamentals

**Usage:** `stock SYMBOL`

**Returns:** Comprehensive fundamental data including:
- Current price and daily movement
- Day/52-week trading ranges
- Volume
- Market cap
- P/E ratios (trailing and forward)
- EPS
- Dividend yield
- Revenue and margins (gross, profit)
- Free cash flow
- Analyst targets and recommendations

**Example:**
```bash
stock [TICKER]
```

**Output:**
```
[Company Name] ([TICKER])
==================================================
Price:        $1,042.50  ▲ +12.30 (+1.19%)
Day Range:    $1,028.00 - $1,055.00
52W Range:    $637.99 - $1,198.09
Volume:       1.23M

Market Cap:   $215.8B
P/E Ratio:    72.15
Fwd P/E:      48.32
EPS (TTM):    $14.45
Div Yield:    N/A

Revenue:      $10.98B
Gross Margin: 79.2%
Profit Margin: 18.5%
FCF:          $3.2B

Analyst Target: $1,150.00 (+10.3% upside)
Recommendation: BUY
```

**Use For:**
- Phase 2 (Initial Screen) valuation context
- Phase 4 (Intrinsic Value Analysis) inputs
- Phase 5 (Multiple Cross-Check) P/E, P/S verification
- Quick fundamentals before earnings call review

### 3. `market` — Market Overview

**Usage:** `market [SYMBOL ...]`

**Returns:**
- Major indices (S&P 500, Nasdaq, Dow, Russell 2000, VIX)
- Sector ETFs (Tech, Healthcare, Financials, Energy, etc.)
- Optional: Additional watchlist symbols

**Example:**
```bash
market [TICKER1] [TICKER2] [TICKER3]
```

**Output:**
```
📈 MARKET OVERVIEW
========================================

Indices:
S&P 500           6,918  ▼ -0.84%
Nasdaq           23,255  ▼ -1.43%
Dow              49,241  ▼ -0.34%
Russell 2K        2,648  ▲ +0.31%
VIX               17.73  ▼ -1.50%

Sectors (ETFs):
Tech             142.08  ▲ +0.57%
Healthcare       154.10  ▼ -0.25%
Financials        53.53  ▼ -0.02%
Energy            51.67  ▼ -0.12%

Watchlist:
[TICKER1]        1042.50  ▲ +1.19%
[TICKER2]         215.30  ▼ -0.45%
[TICKER3]          78.25  ▲ +2.10%
```

**Use For:**
- Morning market context before research
- Sector rotation assessment
- Comparing candidates against sector performance
- Understanding broader market sentiment

### 4. `screen` — Investment Screening (Batch)

**Usage:** `screen SYMBOL [SYMBOL ...]`

**Returns:** Quick investment screen with key metrics for multiple stocks:
- Price and daily change
- Distance from 52-week high (yellow if >30% = potential opportunity)
- Market cap
- P/E ratios (trailing and forward)
- Gross margin
- FCF
- Analyst target with upside %

**Example:**
```bash
screen [TICKER1] [TICKER2] [TICKER3] [TICKER4]
```

**Use For:**
- Phase 2 (Initial Screen) — batch screening of tranche candidates
- Quickly identifying stocks significantly off highs
- Comparing valuation metrics across candidates

---

### 5. `dcf-inputs` — DCF Model Inputs

**Usage:** `dcf-inputs SYMBOL`

**Returns:** All inputs needed for DCF valuation:
- Enterprise Value calculation (Market Cap + Debt - Cash)
- Free Cash Flow breakdown (Operating CF - CapEx)
- FCF margin and EV/FCF multiple
- Growth rates (revenue, earnings)
- All margins (gross, operating, profit, FCF)
- Price context (52W range, distance from high)
- Rule of 40/55 assessment

**Example:**
```bash
dcf-inputs [TICKER]
```

**Use For:**
- Phase 4 (Intrinsic Value Analysis) — all DCF inputs in one command
- Quick Rule of 40 assessment
- Enterprise value calculation without manual math

---

### 6. `comps` — Comparative Analysis

**Usage:** `comps SYMBOL1 SYMBOL2 [SYMBOL3 ...]`

**Returns:** Side-by-side comparison table with:
- Valuation multiples (P/E, EV/Revenue, EV/FCF)
- Growth rates and margins
- Distance from highs
- Analyst targets and upside
- Best-in-category highlighting (green)

**Example:**
```bash
comps [TICKER1] [TICKER2] [TICKER3]
```

**Use For:**
- Template 4 (Comparative Analysis) — automated data collection
- Identifying best value opportunity in a tranche
- Quick quality vs. value assessment

---

### 7. `macd` — MACD Crossover Signals

**Usage:** `macd SYMBOL [SYMBOL ...]`

**Returns:** MACD technical analysis for entry timing:
- MACD line, Signal line, and Histogram values
- Current trend (BULLISH/BEARISH)
- Momentum direction (Strengthening/Weakening)
- Recent crossover events (last 20 days)
- Proximity warning when near crossover

**Example:**
```bash
macd [TICKER1] [TICKER2] [TICKER3]
```

**Output:**
```
[TICKER] @ $269.48
  MACD:       -1.159
  Signal:     -3.453
  Histogram:   2.294
  Trend:    BULLISH
  Momentum: ▲ Strengthening
  Recent crossovers:
    2026-01-28: BULLISH (5 days ago)
```

**Use For:**
- Entry timing after fundamental analysis passes
- Identifying recent bullish crossovers for watchlist stocks
- Monitoring momentum for existing positions
- Avoiding entries during bearish technical setups

**Workflow Integration:**
1. Run fundamental analysis (rubric, DCF)
2. If fundamentals pass, check `macd` for entry timing
3. Wait for bullish crossover before establishing position
4. Monitor momentum for position management

---

### 8. `technicals` — Full Technical Analysis

**Usage:** `technicals SYMBOL [SYMBOL ...]`

**Returns:** Comprehensive technical indicators:
- RSI (14-day) with overbought/oversold status
- 50-day and 200-day SMA with trend direction
- Golden Cross / Death Cross detection (last 20 days)
- Bollinger Bands (20-day, 2σ) with position percentage
- Entry signal summary

**Use For:**
- Confirming entry timing with multiple indicators
- Identifying overbought conditions (RSI >70, near upper Bollinger)
- Identifying oversold conditions (RSI <30, near lower Bollinger)
- Long-term trend confirmation (50/200 SMA relationship)

---

### 9. `earnings` — Earnings Calendar

**Usage:** `earnings SYMBOL [SYMBOL ...]`

**Returns:**
- Next earnings date with days until
- EPS estimates
- Last earnings date and reported EPS
- Sorted upcoming earnings list

**Use For:**
- Avoiding entry before uncertain earnings
- Planning position sizing around volatility events
- Tracking thesis-critical quarterly updates

---

### 10. `insiders` — Insider Transactions

**Usage:** `insiders SYMBOL [SYMBOL ...]`

**Returns:**
- Recent insider buy/sell summary
- Net buying/selling signal
- Individual transaction details (last 5)

**Interpretation:**
- **Insider buying** = strong bullish signal (executives put their own money at risk)
- **Insider selling** = weak signal (could be diversification, taxes, liquidity)
- **Net buying** with multiple executives = very bullish

---

### 11. `holders` — Institutional Ownership

**Usage:** `holders SYMBOL [SYMBOL ...]`

**Returns:**
- Ownership breakdown (insiders vs institutions vs float)
- Top 10 institutional holders with share counts and percentages

**Use For:**
- Validating smart money interest
- Understanding ownership concentration
- Identifying potential catalysts (activist involvement)

---

## Integration with Research Workflow

### Phase 1: Tranche Identification

Before diving into a tranche, check sector performance:
```bash
# Check if sector is under pressure (potential opportunity)
market
```

### Phase 2: Initial Screen

Use `screen` for batch screening of all tranche candidates:
```bash
# Screen all candidates in one command
screen [TICKER1] [TICKER2] [TICKER3] [TICKER4]

# Deep dive on promising candidates (>30% off highs, good fundamentals)
stock [TICKER1]
stock [TICKER2]
```

**Key Metrics to Note:**
- Distance from 52-week high (>30% = potential opportunity)
- Forward P/E vs trailing P/E (market expects growth?)
- FCF margin (verify with web search for trends)
- Analyst target vs current price

### Phase 4: Intrinsic Value Analysis

Use `dcf-inputs` to get all DCF model inputs in one command:
```bash
dcf-inputs [TICKER]
```

**Provides:**
- Enterprise Value (calculated: Market Cap + Debt - Cash)
- FCF breakdown (Operating CF - CapEx)
- FCF margin and EV/FCF
- All margins for operating leverage analysis
- Growth rates
- Rule of 40 assessment
- Price context (distance from highs)

### Phase 5: Multiple Cross-Check

Use CLI data to verify multiples:
```bash
stock [TICKER]
```

**Cross-Reference:**
- P/E ratio from CLI vs. web search results
- Market cap for EV/Revenue calculation
- Compare analyst target to your DCF intrinsic value

## Data Freshness

| Tool | Data Delay | Best For |
|------|-----------|----------|
| `quote` | ~15 min (delayed) | Quick checks, comparisons |
| `stock` | ~15 min (delayed) | Fundamental analysis |
| `market` | ~15 min (delayed) | Market context |

**Note:** For real-time intraday data, use `ticker` in terminal:
```bash
ticker --watchlist [TICKER1],[TICKER2],[TICKER3]
```

## CLI vs Web Search

| Data Type | Use CLI | Use Web Search |
|-----------|---------|----------------|
| Current price | ✅ `quote` | |
| P/E, P/S ratios | ✅ `stock` | |
| Market cap | ✅ `stock` | |
| FCF (current) | ✅ `stock` | |
| Revenue (current) | ✅ `stock` | |
| 52-week range | ✅ `stock` | |
| Analyst targets | ✅ `stock` | |
| NRR/GRR | | ✅ Earnings calls |
| Growth guidance | | ✅ Company filings |
| Competitive dynamics | | ✅ Industry reports |
| AI impact assessment | | ✅ News, transcripts |
| Historical trends | | ✅ SEC filings |

## Python Access (Advanced)

For programmatic access in analysis scripts:

```python
import yfinance as yf

# Single stock
t = yf.Ticker("[TICKER]")
info = t.info
fcf = info.get('freeCashflow')
market_cap = info.get('marketCap')
pe_forward = info.get('forwardPE')

# Multiple stocks
tickers = yf.Tickers("[TICKER1] [TICKER2] [TICKER3]")
for sym in ["[TICKER1]", "[TICKER2]", "[TICKER3]"]:
    print(f"{sym}: ${tickers.tickers[sym].fast_info.last_price:.2f}")

# Historical data for trend analysis
hist = yf.Ticker("[TICKER]").history(period="2y")
```
