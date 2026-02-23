# Investment Research Output Templates

This document provides standardized templates for consistent, high-quality investment analysis outputs.

---

## Template 1: Quick Screen (5-Minute Assessment)

Use for initial filtering before deep dive.

```markdown
## QUICK SCREEN: [TICKER] - [Company Name]

**Tranche:** [e.g., Regulated Vertical SaaS, Construction, Insurance]

### Pass/Fail Criteria
| Criteria | Threshold | Actual | Pass? |
|----------|-----------|--------|-------|
| Gross Retention | >90% | [X]% | ✅/❌ |
| Gross Margin | >60% | [X]% | ✅/❌ |
| Revenue Growth | >10% | [X]% | ✅/❌ |
| Distance from High | >25% | [X]% | ✅/❌ |

### Moat Quick Check
- **Type:** [Switching Costs / Network Effects / Regulatory / Scale]
- **Durability:** [Strong / Moderate / Weak]
- **AI Impact:** [Additive / Neutral / Disruptive]

### Verdict
[ ] PROCEED TO DEEP DIVE
[ ] WATCHLIST - [Reason to wait]
[ ] PASS - [Disqualifying factor]

**One-Line Summary:** [Single sentence on opportunity/concern]
```

---

## Template 2: Full Company Analysis

Use for comprehensive evaluation of companies passing initial screen.

```markdown
# Investment Analysis: [TICKER] - [Company Name]

**Analysis Date:** [Date]
**Current Price:** $[X] | **52-Week Range:** $[Low] - $[High]
**Market Cap:** $[X]B | **Enterprise Value:** $[X]B

---

## Executive Summary

**Investment Thesis (2-3 sentences):**
[Concise statement of why this is or isn't an opportunity]

**Tier Classification:** [HIGH CONVICTION / COMPELLING / WATCH / PASS]
**Rubric Score:** [X]/100
**DCF/EV Ratio:** [X]x (Intrinsic: $[X]B vs. Current EV: $[X]B)
**Margin of Safety:** [X]% (Required: [X]% based on rubric score)

---

## Business Overview

**What They Do:**
[2-3 sentences on core business model]

**Key Products/Services:**
- [Product 1]: [Brief description, % of revenue if known]
- [Product 2]: [Brief description, % of revenue if known]

**Target Market:**
[Who are the customers, what's the TAM]

**Business Model:**
- Revenue Type: [Subscription / Consumption / Hybrid]
- Contract Structure: [Annual / Multi-year / Monthly]
- Pricing Model: [Per seat / Per transaction / Platform fee]

---

## Competitive Moat Assessment

### Moat Type: [Primary moat source]

**Evidence:**
1. [Specific evidence point]
2. [Specific evidence point]
3. [Specific evidence point]

### Moat Durability Assessment

| Factor | Assessment | Evidence |
|--------|------------|----------|
| Switching Costs | [High/Medium/Low] | [Evidence] |
| Data Gravity | [High/Medium/Low] | [Evidence] |
| Regulatory Lock-in | [High/Medium/Low] | [Evidence] |
| Network Effects | [High/Medium/Low] | [Evidence] |

### AI Impact Analysis

**AI Positioning:** [Additive / Neutral / Disruptive]

**Evidence:**
- [How is company integrating AI?]
- [Is AI creating new revenue or threatening existing?]
- [Competitive AI response from others?]

---

## Financial Analysis

### Key Metrics Summary

| Metric | Current | Prior Year | Trend |
|--------|---------|------------|-------|
| Revenue | $[X]M | $[X]M | [X]% |
| Revenue Growth | [X]% | [X]% | [Accel/Decel] |
| Gross Margin | [X]% | [X]% | [+/-] |
| Operating Margin | [X]% | [X]% | [+/-] |
| FCF Margin | [X]% | [X]% | [+/-] |
| NRR | [X]% | [X]% | [+/-] |
| GRR | [X]% | [X]% | [+/-] |

### Rule of 40/55 Assessment
- Growth Rate: [X]%
- FCF Margin: [X]%
- **Combined Score:** [X] ([Below 40 / 40-55 / Above 55])

### Unit Economics

| Metric | Value | Benchmark | Assessment |
|--------|-------|-----------|------------|
| CAC Payback | [X] months | <18 months | [Good/Concern] |
| LTV/CAC | [X]x | >3x | [Good/Concern] |
| Gross Margin | [X]% | >70% | [Good/Concern] |

---

## Risk Assessment

### Primary Risks

1. **[Risk Category]:** [Specific risk description]
   - Probability: [High/Medium/Low]
   - Impact: [High/Medium/Low]
   - Mitigation: [What could address this]

2. **[Risk Category]:** [Specific risk description]
   - Probability: [High/Medium/Low]
   - Impact: [High/Medium/Low]
   - Mitigation: [What could address this]

3. **[Risk Category]:** [Specific risk description]
   - Probability: [High/Medium/Low]
   - Impact: [High/Medium/Low]
   - Mitigation: [What could address this]

### Red Flag Checklist

| Red Flag | Present? | Notes |
|----------|----------|-------|
| Customer concentration >25% | ❌/⚠️ | |
| Gross margin <40% | ❌/⚠️ | |
| Revenue churn >20% | ❌/⚠️ | |
| Platform dependency >50% | ❌/⚠️ | |
| Declining retention | ❌/⚠️ | |
| Management credibility issues | ❌/⚠️ | |

---

## Intrinsic Value Analysis

### Operating Leverage & Margin Expansion

| Metric | 3Y Ago | 2Y Ago | 1Y Ago | LTM | 5Y Target |
|--------|--------|--------|--------|-----|-----------|
| Gross Margin | [X]% | [X]% | [X]% | [X]% | [X]% |
| S&M % of Rev | [X]% | [X]% | [X]% | [X]% | [X]% |
| R&D % of Rev | [X]% | [X]% | [X]% | [X]% | [X]% |
| G&A % of Rev | [X]% | [X]% | [X]% | [X]% | [X]% |
| Operating Margin | [X]% | [X]% | [X]% | [X]% | [X]% |
| FCF Margin | [X]% | [X]% | [X]% | [X]% | [X]% |

**Operating Leverage:** [X]x (% change in Op Income / % change in Revenue)
**Assessment:** [Strong leverage visible / Moderate / No leverage]

### DCF Model Inputs

| Parameter | Value | Rationale |
|-----------|-------|-----------|
| Moat Score | [X]/30 | [Fortress/Strong/Moderate/Weak] |
| Projection Period | [X] years | Based on moat durability |
| LTM FCF | $[X]M | |
| FCF Growth Y1-3 | [X]% | Revenue growth + margin expansion |
| FCF Growth Y4-7 | [X]% | Fade rate applied |
| FCF Growth Y8-10 | [X]% | Approaching terminal |
| WACC | [X]% | Adjusted for moat quality |
| Terminal Multiple | [X]x FCF | |

### DCF Results Summary

| Scenario | Probability | Intrinsic EV | vs. Current EV |
|----------|-------------|--------------|----------------|
| Bull | 25% | $[X]B | [+X]% |
| Base | 50% | $[X]B | [+X]% |
| Bear | 25% | $[X]B | [+X]% |
| **PWIV** | - | **$[X]B** | **[+X]%** |

### Implied vs. Sustainable Growth Analysis

| Metric | Value |
|--------|-------|
| Current EV | $[X]B |
| Market-Implied FCF CAGR | [X]% |
| Moat-Supported FCF CAGR | [X]% |
| **GAP** | **[+/-X]%** |

**Interpretation:** [Market pricing too pessimistic/optimistic/fair]

### Margin of Safety Assessment

| Factor | Value |
|--------|-------|
| Rubric Score | [X]/100 |
| Required MoS | [X]% |
| Actual MoS (PWIV vs. EV) | [X]% |
| **Verdict** | [Attractive / Fair / Overvalued] |

---

## Valuation Multiples (Cross-Check)

### Current Multiples

| Multiple | Current | 5Y Average | vs. Peers |
|----------|---------|------------|-----------|
| P/E (NTM) | [X]x | [X]x | [Premium/Discount] |
| P/S (NTM) | [X]x | [X]x | [Premium/Discount] |
| EV/Revenue | [X]x | [X]x | [Premium/Discount] |
| EV/EBITDA | [X]x | [X]x | [Premium/Discount] |
| EV/FCF | [X]x | [X]x | [Premium/Discount] |

### DCF vs. Multiples Reconciliation

**Do multiples corroborate DCF findings?** [Yes/No]
- [Explanation of any divergence]

### Valuation Context

**Distance from Highs:** [X]% below 52-week high
**Distance from Lows:** [X]% above 52-week low

**What's Priced In:**
[What assumptions does current price reflect?]

**Upside Scenario:**
[What would need to happen for 50%+ upside?]

**Downside Scenario:**
[What would cause 30%+ further decline?]

---

## Catalysts

### Near-Term (0-6 months)
1. [Catalyst with expected timing]
2. [Catalyst with expected timing]

### Medium-Term (6-18 months)
1. [Catalyst with expected timing]
2. [Catalyst with expected timing]

### Long-Term (18+ months)
1. [Catalyst with expected timing]

---

## Full Rubric Score

[Insert completed rubric from RUBRIC.md template]

---

## Conclusion

**Final Score:** [X]/100
**Tier:** [HIGH CONVICTION / COMPELLING / WATCH / PASS]

**Key Conviction Points:**
1. [Why this is attractive]
2. [Why this is attractive]
3. [Why this is attractive]

**Key Concerns:**
1. [What gives pause]
2. [What gives pause]

**Recommended Action:**
[Specific recommendation with rationale]

**Position Sizing Guidance:**
[Based on conviction level]

**Re-evaluation Triggers:**
- [Event that would change thesis]
- [Event that would change thesis]
```

---

## Template 3: Sector/Tranche Overview

Use for mapping an entire vertical before individual company analysis.

```markdown
# Sector Analysis: [Tranche Name]

**Analysis Date:** [Date]

---

## Sector Characteristics

**Definition:**
[What defines this tranche]

**TAM:** $[X]B (growing at [X]% CAGR)

**Key Verticals Within:**
- [Sub-vertical 1]
- [Sub-vertical 2]
- [Sub-vertical 3]

---

## Moat Characteristics

**Primary Moat Sources in This Tranche:**

| Moat Type | Strength | Evidence |
|-----------|----------|----------|
| Regulatory Switching Costs | [Strong/Moderate/Weak] | [Why] |
| Workflow Integration | [Strong/Moderate/Weak] | [Why] |
| Data Gravity | [Strong/Moderate/Weak] | [Why] |
| Network Effects | [Strong/Moderate/Weak] | [Why] |

**AI Impact on Tranche:**
- [Is AI additive or disruptive to this sector?]
- [Which companies benefit vs. suffer?]

---

## Competitive Landscape

### Market Leaders

| Company | Ticker | Market Share | Key Strength |
|---------|--------|--------------|--------------|
| [Company 1] | [TICK] | [X]% | [Strength] |
| [Company 2] | [TICK] | [X]% | [Strength] |
| [Company 3] | [TICK] | [X]% | [Strength] |

### Emerging Challengers
- [Company]: [Why they matter]
- [Company]: [Why they matter]

### Competitive Dynamics
[How do companies compete? Price? Features? Integration?]

---

## Investment Opportunity Assessment

### Why This Tranche Now?

**Tailwinds:**
1. [Secular trend benefiting sector]
2. [Secular trend benefiting sector]

**Headwinds:**
1. [Challenge facing sector]
2. [Challenge facing sector]

### Market Sentiment

**Current Narrative:**
[What does the market believe about this sector?]

**Contrarian View:**
[What might the market be missing?]

---

## Candidate Ranking

| Rank | Company | Ticker | Est. Rubric | Discount from High | Priority |
|------|---------|--------|-------------|-------------------|----------|
| 1 | [Name] | [TICK] | [X]/100 | [X]% | DEEP DIVE |
| 2 | [Name] | [TICK] | [X]/100 | [X]% | DEEP DIVE |
| 3 | [Name] | [TICK] | [X]/100 | [X]% | WATCHLIST |
| 4 | [Name] | [TICK] | [X]/100 | [X]% | PASS |

---

## Next Steps

1. **Deep Dive:** [Company to analyze first and why]
2. **Research Gaps:** [What additional data is needed]
3. **Monitoring:** [Key metrics to track for the sector]
```

---

## Template 4: Comparative Analysis

Use for head-to-head comparison of 2-3 companies in same tranche.

```markdown
# Comparative Analysis: [Company A] vs. [Company B] vs. [Company C]

**Tranche:** [Sector name]
**Analysis Date:** [Date]

---

## Overview Comparison

| Metric | [Company A] | [Company B] | [Company C] | Winner |
|--------|-------------|-------------|-------------|--------|
| Market Cap | $[X]B | $[X]B | $[X]B | - |
| Revenue (TTM) | $[X]M | $[X]M | $[X]M | - |
| Revenue Growth | [X]% | [X]% | [X]% | [Best] |
| Gross Margin | [X]% | [X]% | [X]% | [Best] |
| Operating Margin | [X]% | [X]% | [X]% | [Best] |
| FCF Margin | [X]% | [X]% | [X]% | [Best] |
| NRR | [X]% | [X]% | [X]% | [Best] |
| GRR | [X]% | [X]% | [X]% | [Best] |
| Rule of 40 | [X] | [X] | [X] | [Best] |

---

## Moat Comparison

| Factor | [Company A] | [Company B] | [Company C] |
|--------|-------------|-------------|-------------|
| Primary Moat | [Type] | [Type] | [Type] |
| Moat Durability | [X]/10 | [X]/10 | [X]/10 |
| AI Positioning | [Add/Neut/Disr] | [Add/Neut/Disr] | [Add/Neut/Disr] |
| Competitive Position | [Leader/Chal] | [Leader/Chal] | [Leader/Chal] |

---

## Valuation Comparison

### Multiples

| Multiple | [Company A] | [Company B] | [Company C] | Cheapest |
|----------|-------------|-------------|-------------|----------|
| P/E (NTM) | [X]x | [X]x | [X]x | [Best] |
| P/S (NTM) | [X]x | [X]x | [X]x | [Best] |
| EV/Revenue | [X]x | [X]x | [X]x | [Best] |
| EV/FCF | [X]x | [X]x | [X]x | [Best] |
| Distance from High | [X]% | [X]% | [X]% | [Best] |

### Intrinsic Value (DCF)

| Metric | [Company A] | [Company B] | [Company C] | Best Value |
|--------|-------------|-------------|-------------|------------|
| Current EV | $[X]B | $[X]B | $[X]B | - |
| DCF Intrinsic Value | $[X]B | $[X]B | $[X]B | - |
| DCF/EV Ratio | [X]x | [X]x | [X]x | [Highest] |
| Margin of Safety | [X]% | [X]% | [X]% | [Highest] |
| Market-Implied FCF CAGR | [X]% | [X]% | [X]% | [Lowest] |
| Moat-Supported FCF CAGR | [X]% | [X]% | [X]% | [Highest] |
| **Growth Gap** | [+/-X]% | [+/-X]% | [+/-X]% | [Most positive] |

---

## Rubric Score Summary

| Section | [Company A] | [Company B] | [Company C] |
|---------|-------------|-------------|-------------|
| A: Moat (30) | [X] | [X] | [X] |
| B: Revenue (25) | [X] | [X] | [X] |
| C: Unit Econ (20) | [X] | [X] | [X] |
| D: Risk (15) | [X] | [X] | [X] |
| E: Growth (10) | [X] | [X] | [X] |
| **TOTAL** | **[X]** | **[X]** | **[X]** |

---

## Investment Verdict

**Best Quality Business:** [Company] because [reason]

**Best Value Opportunity:** [Company] because [reason]

**Best Risk/Reward:** [Company] because [reason]

**Recommended Allocation:**
- [Company X]: [X]% of position - [Why]
- [Company Y]: [X]% of position - [Why]
- [Company Z]: Pass - [Why]
```

---

## Template 5: Thesis Update / Re-evaluation

Use when revisiting an existing position or thesis.

```markdown
# Thesis Update: [TICKER] - [Company Name]

**Update Date:** [Date]
**Original Analysis Date:** [Date]
**Trigger:** [What prompted this update]

---

## Score Change Summary

| Metric | Previous | Current | Change |
|--------|----------|---------|--------|
| Rubric Score | [X]/100 | [X]/100 | [+/-X] |
| Tier | [Tier] | [Tier] | [Same/Changed] |

---

## What Changed

### Positive Developments
1. [Development and impact on thesis]
2. [Development and impact on thesis]

### Negative Developments
1. [Development and impact on thesis]
2. [Development and impact on thesis]

### Neutral/Clarifying
1. [Development]

---

## Rubric Section Changes

| Section | Previous | Current | Notes |
|---------|----------|---------|-------|
| A1. Moat Type | [X] | [X] | [Why changed] |
| A2. Durability | [X] | [X] | [Why changed] |
| A3. Trend | [X] | [X] | [Why changed] |
| B5. Retention | [X] | [X] | [Why changed] |
| ... | ... | ... | ... |

---

## Updated Thesis

**Original Thesis:**
[What was the original investment case]

**Updated Thesis:**
[How has it evolved]

**Conviction Level Change:** [Increased / Decreased / Unchanged]

---

## Action Recommendation

[ ] INCREASE POSITION - [Rationale]
[ ] MAINTAIN POSITION - [Rationale]
[ ] REDUCE POSITION - [Rationale]
[ ] EXIT POSITION - [Rationale]
[ ] CONTINUE MONITORING - [Rationale]

**Next Re-evaluation Trigger:**
[What would prompt next review]
```

---

## Usage Guidelines

1. **Match template to purpose** — Don't use full analysis template for quick screens
2. **Fill in actual data** — Templates are frameworks, not fill-in-the-blank exercises
3. **Be specific** — Vague assessments defeat the purpose
4. **Update consistently** — Use same template for same company over time
5. **Note data sources** — Especially for key metrics that drive the thesis
