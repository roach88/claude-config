# Intrinsic Value & DCF Framework

This document provides the valuation methodology that connects moat quality to intrinsic value. The goal is to identify **structural valuation gaps**—situations where the market's implied FCF growth rate is significantly below what the moat can sustain.

---

## Core Principle

**Moat durability determines FCF projection confidence.**

A company with a 10-year durable moat can sustain FCF growth longer than one with a 3-year moat. The market often prices all SaaS companies with similar multiples regardless of moat durability—this creates opportunities.

**The Framework:**
```
Moat Assessment → FCF Growth Assumptions → DCF Intrinsic Value → Compare to EV → Margin of Safety
```

---

## DCF/EV Ratio Analysis

### Step 1: Calculate Current Enterprise Value

```
Enterprise Value = Market Cap + Total Debt - Cash & Equivalents
```

**Data Sources:**
- Market cap: Current stock price × shares outstanding
- Debt: Most recent 10-Q/10-K balance sheet
- Cash: Most recent 10-Q/10-K balance sheet

### Step 2: Establish Base FCF

Use **Last Twelve Months (LTM) Free Cash Flow**:
```
FCF = Operating Cash Flow - Capital Expenditures
```

For SaaS companies, also note:
- Capitalized software development costs (add back to CapEx if material)
- Stock-based compensation (already excluded from operating cash flow in FCF)

### Step 3: Project FCF Based on Moat-Informed Assumptions

This is where moat scoring directly informs valuation.

---

## Moat-to-FCF Projection Matrix

### FCF Growth Rate Assumptions by Moat Score

| Moat Score (A1+A2+A3) | Moat Durability | FCF Growth Confidence | Projection Period |
|-----------------------|-----------------|----------------------|-------------------|
| 25-30/30 | Fortress (20+ years) | Very High | 15 years |
| 20-24/30 | Strong (10-20 years) | High | 10 years |
| 15-19/30 | Moderate (5-10 years) | Medium | 7 years |
| 10-14/30 | Weak (2-5 years) | Low | 5 years |
| <10/30 | Minimal (<2 years) | Very Low | 3 years |

### FCF Growth Rate Calibration

**Starting Point:** Current revenue growth rate, adjusted for:

| Factor | Adjustment | Rationale |
|--------|------------|-----------|
| Operating leverage visible | +2-5% FCF growth above rev growth | Margins expand as scale increases |
| Margin expansion potential | +3-7% FCF growth above rev growth | Unit economics improve |
| Growth deceleration expected | -2-4% per year fade | Law of large numbers |
| AI additive positioning | +1-2% sustained | New monetization vectors |
| AI disruptive risk | -3-5% terminal adjustment | Pricing pressure |

---

## Operating Leverage & Margin Expansion Analysis

**This is critical.** FCF growth ≠ revenue growth. The best businesses show FCF growing faster than revenue due to operating leverage.

### Margin Expansion Indicators

| Metric | Signal | FCF Implication |
|--------|--------|-----------------|
| Gross margin trend | Improving = pricing power/mix shift | Higher contribution margin |
| S&M % of revenue declining | Efficient growth | Operating leverage |
| R&D % of revenue stable/declining | Platform maturity | Operating leverage |
| G&A % of revenue declining | Scale economies | Operating leverage |

### Calculate Operating Leverage Factor

```
Operating Leverage = (% Change in Operating Income) / (% Change in Revenue)
```

- **>1.5x:** Strong operating leverage, FCF should grow faster than revenue
- **1.0-1.5x:** Moderate operating leverage
- **<1.0x:** No operating leverage (margins not expanding)

### Historical Margin Analysis Template

| Metric | 3Y Ago | 2Y Ago | 1Y Ago | LTM | Trend | 5Y Target |
|--------|--------|--------|--------|-----|-------|-----------|
| Gross Margin | | | | | | |
| S&M % | | | | | | |
| R&D % | | | | | | |
| G&A % | | | | | | |
| Operating Margin | | | | | | |
| FCF Margin | | | | | | |

---

## DCF Calculation Framework

### Standard Assumptions (Growth Tech Baseline)

| Parameter | Base Value | Range | Notes |
|-----------|------------|-------|-------|
| Discount Rate (WACC) | 10% | 8-12% | Standard for growth tech |
| Terminal Growth Rate | 3% | 2-4% | Long-term GDP proxy |
| Projection Period | 10 years | 5-15 | Based on moat durability |
| Terminal Multiple | 15-20x FCF | 12-25x | Mature software multiple |

### Adjustments by Company Profile

**Fortress Moat (25-30/30):**
- WACC: 9% (lower risk premium)
- Terminal multiple: 20-25x FCF
- Projection period: 15 years

**Strong Moat (20-24/30):**
- WACC: 10%
- Terminal multiple: 18-22x FCF
- Projection period: 10 years

**Moderate Moat (15-19/30):**
- WACC: 11%
- Terminal multiple: 15-18x FCF
- Projection period: 7 years

**Weak Moat (<15/30):**
- WACC: 12%
- Terminal multiple: 12-15x FCF
- Projection period: 5 years

---

## DCF Calculation Template

### Inputs Summary

```
Company: [TICKER]
Analysis Date: [Date]
Moat Score: [X]/30

Current Financials:
- LTM FCF: $[X]M
- Current EV: $[X]B
- Current P/FCF: [X]x

Projection Assumptions:
- Base FCF Growth (Year 1-3): [X]%
- FCF Growth Fade Rate: [X]% per year
- Terminal FCF Growth: 3%
- WACC: [X]%
- Terminal Multiple: [X]x FCF
```

### 10-Year Projection

| Year | Revenue Growth | Operating Margin | FCF ($M) | FCF Growth | Discount Factor | PV of FCF |
|------|---------------|------------------|----------|------------|-----------------|-----------|
| 0 (LTM) | - | - | [Base] | - | - | - |
| 1 | | | | | 0.909 | |
| 2 | | | | | 0.826 | |
| 3 | | | | | 0.751 | |
| 4 | | | | | 0.683 | |
| 5 | | | | | 0.621 | |
| 6 | | | | | 0.564 | |
| 7 | | | | | 0.513 | |
| 8 | | | | | 0.467 | |
| 9 | | | | | 0.424 | |
| 10 | | | | | 0.386 | |

### Terminal Value Calculation

**Method 1: Gordon Growth Model**
```
Terminal Value = Year 10 FCF × (1 + g) / (WACC - g)
where g = terminal growth rate (3%)
```

**Method 2: Exit Multiple**
```
Terminal Value = Year 10 FCF × Terminal Multiple
```

**Use both methods** and weight average (typically 50/50).

### Intrinsic Value Summary

```
Sum of PV of FCF (Years 1-10): $[X]B
PV of Terminal Value: $[X]B
Total Intrinsic Value (EV): $[X]B

Current EV: $[X]B
Intrinsic vs. Current: [+/-X]%
```

---

## DCF/EV Ratio Interpretation

### The Key Metric: Intrinsic Value / Current EV

| Ratio | Interpretation | Action |
|-------|---------------|--------|
| >1.40 | Significantly undervalued (40%+ upside) | HIGH CONVICTION if moat supports |
| 1.20-1.40 | Moderately undervalued (20-40% upside) | COMPELLING |
| 1.00-1.20 | Fairly valued to slightly undervalued | WATCH for better entry |
| 0.80-1.00 | Fairly valued to slightly overvalued | Requires catalyst to justify |
| <0.80 | Overvalued | PASS unless thesis changes |

### Implied FCF Growth Analysis

**Reverse Engineer:** What FCF growth rate is the market pricing in?

```
Find growth rate (g) where:
DCF(g) = Current EV
```

Then compare to **sustainable FCF growth based on moat:**

| Implied vs. Sustainable | Interpretation |
|------------------------|----------------|
| Implied < Sustainable by >5% | Market too pessimistic, structural gap |
| Implied ≈ Sustainable (±5%) | Fairly valued |
| Implied > Sustainable by >5% | Market too optimistic, avoid |

---

## Margin of Safety Framework

### Quality-Adjusted Margin of Safety Requirements

| Rubric Score | Minimum MoS Required | Rationale |
|--------------|---------------------|-----------|
| 80-100 | 15% | Exceptional quality reduces required discount |
| 70-79 | 20% | High quality, still need buffer |
| 60-69 | 30% | Good quality, meaningful discount required |
| 50-59 | 40% | Concerns require larger discount |
| <50 | 50%+ or PASS | Material issues, deep discount or avoid |

### Three-Scenario Valuation

Always calculate intrinsic value under three scenarios:

**Bull Case (25% weight):**
- FCF growth at high end of moat-supported range
- Full margin expansion achieved
- Multiple expansion on AI monetization

**Base Case (50% weight):**
- FCF growth at midpoint of moat-supported range
- Partial margin expansion
- Multiple stable

**Bear Case (25% weight):**
- FCF growth at low end of range
- Margin compression from competition
- Multiple contraction on growth fade

**Probability-Weighted Intrinsic Value:**
```
PWIV = (Bull × 0.25) + (Base × 0.50) + (Bear × 0.25)
```

---

## Valuation Red Flags

### Automatic Downgrades

| Red Flag | Valuation Impact |
|----------|------------------|
| Implied FCF growth >25% for 10+ years | Market pricing in perfection; avoid |
| Current P/FCF >50x with <20% growth | Valuation disconnect; avoid |
| Negative FCF with no clear path | Cannot DCF; use revenue multiples with high skepticism |
| >50% of value in terminal | Too much uncertainty; shorten projection period |

### Sanity Checks

Before finalizing intrinsic value, verify:

1. **Is the implied terminal revenue reasonable?** If projecting $50B revenue for a company in a $30B TAM, reconsider.

2. **Is the margin expansion achievable?** Compare to best-in-class peers. 50% FCF margins are rare.

3. **Does the FCF growth trajectory make sense?** 30% growth for 10 years means 13x FCF increase. Is that realistic?

---

## Complete Valuation Output Template

```
=================================================================
INTRINSIC VALUE ANALYSIS: [TICKER]
=================================================================

CURRENT FINANCIALS
-----------------------------------------------------------------
Market Cap:          $[X]B
Enterprise Value:    $[X]B
LTM FCF:             $[X]M
Current P/FCF:       [X]x
Current EV/FCF:      [X]x

MOAT-INFORMED ASSUMPTIONS
-----------------------------------------------------------------
Moat Score:          [X]/30 → [Fortress/Strong/Moderate/Weak]
Projection Period:   [X] years
WACC:                [X]%
Terminal Multiple:   [X]x

FCF Growth Assumptions:
- Years 1-3:         [X]% (based on [revenue growth + margin expansion])
- Years 4-7:         [X]% (fade to [X]%)
- Years 8-10:        [X]% (approaching terminal)
- Terminal:          3%

MARGIN EXPANSION ANALYSIS
-----------------------------------------------------------------
Operating Leverage:  [X]x (FCF growth vs. revenue growth)
Margin Expansion:    [X]% expected over projection period

| Metric              | Current | Year 5 Target | Year 10 Target |
|---------------------|---------|---------------|----------------|
| Operating Margin    | [X]%    | [X]%          | [X]%           |
| FCF Margin          | [X]%    | [X]%          | [X]%           |

DCF RESULTS
-----------------------------------------------------------------
Sum of PV FCF:       $[X]B
PV Terminal Value:   $[X]B
INTRINSIC VALUE:     $[X]B

Current EV:          $[X]B
Upside/(Downside):   [+/-X]%

SCENARIO ANALYSIS
-----------------------------------------------------------------
Bull Case (25%):     $[X]B intrinsic ([X]% upside)
Base Case (50%):     $[X]B intrinsic ([X]% upside)
Bear Case (25%):     $[X]B intrinsic ([X]% upside)
PWIV:                $[X]B ([X]% upside)

IMPLIED GROWTH ANALYSIS
-----------------------------------------------------------------
Market-Implied FCF CAGR: [X]%
Moat-Supported FCF CAGR: [X]%
GAP:                     [X]% (Undervalued if positive)

VALUATION VERDICT
-----------------------------------------------------------------
Intrinsic/EV Ratio:  [X]x
Margin of Safety:    [X]%
Required MoS:        [X]% (based on [X]/100 rubric score)

[ ] ATTRACTIVE - MoS exceeds requirement
[ ] FAIR VALUE - MoS below requirement but close
[ ] OVERVALUED - Negative MoS, market pricing perfection
=================================================================
```

---

## Integration with Research Workflow

**After completing Rubric (Phase 3), before Catalysts (Phase 5):**

### New Phase 4: Intrinsic Value Analysis

1. **Calculate Operating Leverage** — Is FCF growing faster than revenue?
2. **Project Margin Expansion** — Where can margins go based on peers and scale?
3. **Build FCF Projections** — Use moat score to inform growth confidence
4. **Calculate DCF** — Three scenarios, probability-weighted
5. **Compare to EV** — Find the structural gap (or lack thereof)
6. **Determine Margin of Safety** — Does discount meet quality-adjusted threshold?

### Position Sizing Update

| Valuation Assessment | Position Size Guidance |
|---------------------|----------------------|
| >30% MoS + 75+ Rubric | Full position (10-12% of portfolio) |
| 20-30% MoS + 70+ Rubric | Meaningful position (6-8%) |
| 15-20% MoS + 65+ Rubric | Starter position (3-5%) |
| <15% MoS OR <65 Rubric | No position; wait for better entry |

---

## Search Queries for Valuation Data

```
[TICKER] free cash flow margin
[TICKER] operating cash flow CapEx
[TICKER] enterprise value
[TICKER] margin expansion operating leverage
[TICKER] FCF growth history
[TICKER] long-term financial model
[TICKER] analyst DCF price target
[TICKER] LTM TTM financials
```
