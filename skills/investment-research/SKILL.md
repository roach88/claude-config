---
name: investment-research
description: Systematic, contrarian SaaS investment research using Bill Gurley-style fundamental analysis. Connects moat durability to FCF projections via DCF/intrinsic value analysis to identify structural valuation gaps. Evaluates revenue quality, competitive moats, unit economics, margin expansion potential, and identifies quality businesses trading at discounts. Includes 100-point rubric + DCF framework.
version: 1.1.0
author: Tyler's Investment Lab
---

# Investment Research Skill

This skill guides systematic, skeptical investment research focused on identifying quality software businesses where the market has overcorrected—typically due to AI disruption fears, growth deceleration concerns, or sector rotation. The approach is fundamentally contrarian: we seek genuine value opportunities, not momentum plays.

## Core Philosophy

**The Gurley Doctrine:** The best investments are quality businesses with durable moats trading at significant discounts to intrinsic value because the market is temporarily mispricing risk.

### Key Principles

1. **Default to Skepticism** — A score of 3/5 is the baseline assumption. Higher scores require affirmative evidence.
2. **Moat is Non-Negotiable** — A company scoring <15/30 on moat should rarely score above 60 total, regardless of other factors.
3. **Growth Without Quality is a Trap** — High growth with weak moat and poor unit economics is "profitless prosperity."
4. **Retention is the Moat Signal** — Elite tier: NRR >120%, GRR >95%. Below 90% GRR = leaky bucket.
5. **AI is Context-Dependent** — For some businesses AI is additive (monetizable feature), for others it's disruptive (existential threat to pricing model).
6. **Moat Durability → FCF Confidence** — A fortress moat justifies projecting FCF growth 15 years; a weak moat, only 5. DCF/EV ratio reveals structural mispricings where market-implied growth diverges from moat-supported growth.
7. **Margin Expansion is the Hidden Value** — Operating leverage means FCF can grow faster than revenue. Analyze S&M efficiency, R&D leverage, and G&A scale to project margin expansion trajectory.

## When to Use This Skill

- Evaluating individual software/SaaS companies for investment
- Screening sectors or tranches for quality opportunities
- Comparing companies within a vertical
- Building investment theses with supporting evidence
- Stress-testing bull/bear cases on existing positions

## Research Workflow

### Phase 0: Discovery (REQUIRED)
**Before screening any companies, you must discover them through research — not recall them from training data.**

This phase prevents confabulation: pulling company names from prior knowledge and pretending to "discover" them through research.

**Discovery Search Rules:**
1. **No proper nouns in initial searches** — Start with category-level queries
2. **Document what you FIND, not what you "know"** — If a company name appears in your search, cite the source
3. **Source every candidate** — Each company entering the screen must have a discovery source

**Required Discovery Searches (per tranche):**
```
"[tranche vertical] software market leaders"
"top [industry] SaaS companies publicly traded"
"[vertical] software stocks ETF holdings"
"Gartner magic quadrant [category] leaders"
```

**Anti-Confabulation Check:**
Before searching for a specific company by name, ask: "How do I know this name?"
- **This session** → Proceed (cite where you found it)
- **Training data** → STOP — do a discovery search first

**Discovery Output:**
| Company | Ticker | Discovery Source | Tranche Fit |
|---------|--------|------------------|-------------|
| [Found] | [Found] | [URL or search result] | [Which tranche] |

Only companies with documented discovery sources proceed to Phase 1.

---

### Phase 1: Tranche Identification
Before diving into individual companies, identify which *tranches* (category groupings) are likely to contain high-quality, defensible businesses:

**High-Quality Tranche Characteristics:**
- Regulatory switching costs (FDA, state regulators, compliance requirements)
- Mission-critical workflow integration (can't operate without it)
- High gross retention rates (>95% GRR)
- Non-discretionary spend (security, compliance, regulatory)
- AI-additive positioning (AI enhances rather than threatens the model)

**Tranche Framework:**
| Tranche | Example Verticals | Moat Source | AI Risk |
|---------|-------------------|-------------|---------|
| Regulated Vertical | Life sciences, insurance, government | Regulatory switching costs | Low |
| Infrastructure | Construction, manufacturing | Workflow lock-in | Low |
| Financial Systems | Accounting close, treasury, ERP | Audit trail requirements | Low-Medium |
| IT Operations | ITSM, observability | Platform consolidation | Medium |
| Productivity/Collaboration | Project management, communication | Network effects (weaker) | Medium-High |
| Creative Tools | Design, content creation | Brand/ecosystem | High |

### Phase 2: Initial Screen
For each candidate company, quickly assess:

1. **Retention Metrics** — What's GRR? NRR? If not disclosed or <90%, flag immediately.
2. **Distance from Highs** — How much has it corrected? >30% off highs = potential opportunity.
3. **Growth Trajectory** — Is deceleration priced in, or is market still catching up?
4. **Moat Type** — What creates switching costs? Is it durable?

### Phase 3: Deep Dive (Full Rubric)
For companies passing initial screen, run the complete 100-point rubric. See RUBRIC.md for detailed scoring criteria.

### Phase 4: Intrinsic Value Analysis (Critical)
**This is where moat quality connects to valuation.** See VALUATION.md for complete framework.

Great businesses can still be bad investments at wrong prices. The key insight: **moat durability determines FCF projection confidence**.

**4A. Operating Leverage Assessment**
- Is FCF growing faster than revenue? (Operating leverage > 1.0x = margins expanding)
- What margin expansion is achievable based on peers and scale economics?
- Where are the levers: S&M efficiency, R&D leverage, G&A scale?

**4B. FCF Projection (Moat-Informed)**
| Moat Score (A1+A2+A3) | Projection Confidence | Period |
|-----------------------|----------------------|--------|
| 25-30/30 (Fortress) | Very High | 15 years |
| 20-24/30 (Strong) | High | 10 years |
| 15-19/30 (Moderate) | Medium | 7 years |
| <15/30 (Weak) | Low | 5 years |

**4C. DCF Calculation**
- Calculate intrinsic value: sum of discounted FCFs + terminal value
- Run three scenarios: Bull (25%), Base (50%), Bear (25%)
- Probability-weighted intrinsic value = expected value

**4D. DCF/EV Ratio Analysis (The Structural Gap Test)**
```
Intrinsic Value / Current EV = DCF/EV Ratio
```
- >1.40: Significantly undervalued (40%+ upside)
- 1.20-1.40: Moderately undervalued
- 1.00-1.20: Fairly valued
- <1.00: Overvalued

**4E. Implied Growth Analysis**
Reverse engineer: What FCF growth is market pricing in?
- If market-implied FCF CAGR << moat-supported FCF CAGR → structural opportunity
- If market-implied > moat-supported → market pricing perfection, avoid

**4F. Margin of Safety Requirement**
| Rubric Score | Minimum MoS |
|--------------|-------------|
| 80-100 | 15% |
| 70-79 | 20% |
| 60-69 | 30% |
| 50-59 | 40% |
| <50 | 50%+ or PASS |

### Phase 5: Multiple Cross-Check
Cross-reference DCF findings with market multiples:
- P/E, P/S, EV/Revenue vs. historical range and peers
- Rule of 40/55 (Growth % + FCF Margin %)
- Do multiples corroborate or contradict DCF findings?

### Phase 6: Catalyst Identification
What could close the gap between price and value?
- Earnings beats demonstrating AI is additive
- Retention metrics holding/improving
- New product monetization (AI features)
- Sector rotation back to quality
- M&A activity (strategic value recognition)

## Market Data Tools

**Use CLI tools for real-time price and fundamental data.** See MARKET_DATA.md for detailed usage.

| Command | Purpose | Example |
|---------|---------|---------|
| `quote` | Fast price quotes | `quote [TICKER1] [TICKER2]` |
| `stock` | Detailed fundamentals | `stock [TICKER]` |
| `market` | Market/sector overview | `market [TICKER1] [TICKER2]` |
| `screen` | Batch investment screen | `screen [TICKER1] [TICKER2] [TICKER3]` |
| `dcf-inputs` | All DCF model inputs | `dcf-inputs [TICKER]` |
| `comps` | Side-by-side comparison | `comps [TICKER1] [TICKER2]` |
| `macd` | MACD crossover signals | `macd [TICKER1] [TICKER2]` |
| `technicals` | RSI, SMA, Bollinger | `technicals [TICKER1] [TICKER2]` |
| `earnings` | Earnings calendar | `earnings [TICKER1] [TICKER2]` |
| `insiders` | Insider transactions | `insiders [TICKER]` |
| `holders` | Institutional ownership | `holders [TICKER]` |

**Workflow Integration:**
- **Phase 1 (Tranche):** Run `market` to check sector health
- **Phase 2 (Initial Screen):** Run `screen` on all candidates → identifies stocks >30% off highs
- **Phase 4 (Intrinsic Value):** Run `dcf-inputs` for EV, FCF, margins, Rule of 40
- **Phase 5 (Multiple Cross-Check):** Run `comps` for head-to-head comparison
- **Entry Timing:** Run `macd` + `technicals` for technical signals before entry
- **Catalyst Check:** Run `earnings` to avoid entry before uncertain events
- **Conviction Check:** Run `insiders` + `holders` to validate smart money alignment

## Search Strategy

Effective investment research requires triangulated data from multiple sources. See SEARCH_STRATEGIES.md for detailed query patterns.

**Key Data Points to Verify:**
- Net Revenue Retention (NRR) and Gross Revenue Retention (GRR)
- Subscription/recurring revenue as % of total
- Free cash flow margins and trends
- Customer concentration (top 10 customers as % of revenue)
- Organic vs. inorganic growth breakdown
- Competitive positioning and market share

## Output Standards

All analysis should include:
1. **Investment Thesis** — 2-3 sentence summary of the opportunity
2. **Rubric Score** — Full 100-point scoring with notes
3. **Moat Assessment** — Detailed evaluation of competitive advantage
4. **Intrinsic Value Analysis** — DCF/EV ratio, implied vs. sustainable FCF growth, margin of safety
5. **Margin Expansion Analysis** — Operating leverage, FCF growth vs. revenue growth trajectory
6. **Risk Factors** — What could go wrong (be specific)
7. **Valuation Context** — Where it trades vs. where it should (multiples + DCF)
8. **Tier Classification** — High Conviction / Compelling / Watch / Pass

## Red Flags (Immediate Disqualification Triggers)

See RUBRIC.md Section "Red Flags" for detailed score caps and disqualifiers.

**Hard Stops:**
- Negative unit economics at scale
- Existential platform dependency (>50% from single partner)
- Fraud or accounting manipulation
- Structural decline (core market shrinking >10% annually)

**Major Concerns (Max Score 60):**
- Single customer >25% of revenue
- Gross margin <40%
- Revenue churn >20% annually
- No defensible competitive advantage
- Negative marginal profitability

## File References

- **RUBRIC.md** — Complete 100-point scoring system with criteria
- **VALUATION.md** — DCF framework, margin expansion analysis, intrinsic value methodology
- **SEARCH_STRATEGIES.md** — Query patterns and data triangulation
- **MARKET_DATA.md** — CLI tools for real-time price and fundamental data
- **TEMPLATES.md** — Output templates for consistent analysis
- **TRANCHES.md** — Detailed tranche framework and candidates

## Critical Reminders

1. **Never tell the user what they want to hear.** If the analysis shows a company is overvalued or has weak fundamentals, say so clearly.

2. **Verify before trusting.** Search results can be outdated or wrong. Cross-reference key metrics from multiple sources.

3. **Retention is truth.** Management can spin growth narratives, but retention rates reveal whether customers actually value the product.

4. **The market isn't always wrong.** Sometimes a beaten-down stock deserves to be beaten down. Look for disconnects between price and *fundamentals*, not just price movements.

5. **Position sizing follows conviction.** High Conviction (75+) = larger position. Compelling (65-74) = starter position. Watch (<65) = no position until thesis improves.
