# Investment Research Search Strategies

This document outlines effective search patterns for gathering investment data. The goal is to triangulate information from multiple sources to verify key metrics and build conviction.

## Core Search Principles

### 1. Query Construction

**Keep queries concise (1-6 words for best results)**

| Goal | Good Query | Bad Query |
|------|------------|-----------|
| Find NRR data | `[TICKER] NRR 2025` | `What is [Company]'s net revenue retention rate for the fiscal year 2025` |
| Competitive analysis | `[Company A] vs [Company B] [industry]` | `How does [Company A] compete with [Company B] in the [industry] market` |
| Earnings data | `[TICKER] Q3 2025 earnings ARR` | `[Company] third quarter 2025 earnings call annual recurring revenue` |

**Use ticker symbols for precision:**
- `[TICKER] Q4 2025 guidance`
- `[TICKER] retention rate NRR`
- `[TICKER] gross margin [industry]`

### 2. Search Sequence Strategy

For comprehensive company analysis, use this ordered approach:

**Round 1: Financial Metrics**
```
[TICKER] Q[X] 202[X] revenue earnings
[TICKER] net revenue retention NRR
[TICKER] gross retention rate GRR
[TICKER] subscription revenue growth
[TICKER] free cash flow margin
```

**Round 2: Competitive Position**
```
[TICKER] market share [industry]
[TICKER] vs [competitor] comparison
[industry] SaaS market leader 2025 2026
[TICKER] competitive moat switching costs
```

**Round 3: AI Impact Assessment**
```
[TICKER] AI product announcement 2025
[TICKER] AI monetization revenue
[industry] AI disruption threat
[TICKER] AI agents [product name]
```

**Round 4: Valuation Context**
```
[TICKER] stock price 52 week high low
[TICKER] analyst price target
[TICKER] valuation P/E P/S multiple
[industry] SaaS valuations 2026
```

### 3. Triangulation Requirements

**Never rely on a single source for key metrics.** Cross-reference:

| Metric | Primary Source | Verification Sources |
|--------|---------------|---------------------|
| NRR/GRR | Company earnings call | Analyst reports, investor presentations |
| Revenue growth | SEC filings (10-Q, 10-K) | Press releases, earnings transcripts |
| Market share | Industry reports | Competitor filings, analyst estimates |
| Competitive dynamics | Management commentary | Customer reviews, industry publications |

## Metric-Specific Search Patterns

### Retention Metrics (Critical)

**Net Revenue Retention (NRR):**
```
[TICKER] net revenue retention
[TICKER] dollar-based retention
[TICKER] NRR 2025 2024 trend
```

**Gross Revenue Retention (GRR):**
```
[TICKER] gross retention rate
[TICKER] logo retention churn
[TICKER] customer renewal rate
```

**Warning Signs to Search For:**
```
[TICKER] churn increase
[TICKER] customer loss
[TICKER] retention decline
```

### Competitive Moat

**Switching Cost Evidence:**
```
[TICKER] switching costs integration
[TICKER] customer lock-in
[TICKER] migration complexity
```

**Regulatory Moat:**
```
[TICKER] FDA compliance validation
[TICKER] regulatory requirements switching
[industry] compliance switching costs
```

**Network Effects:**
```
[TICKER] marketplace ecosystem
[TICKER] platform network effects
[TICKER] partner ecosystem growth
```

### AI Impact Assessment

**AI-Additive Signals:**
```
[TICKER] AI revenue monetization
[TICKER] AI product pricing
[TICKER] AI ARR contribution
[TICKER] generative AI feature
```

**AI-Disruptive Risk:**
```
[TICKER] AI competition threat
[TICKER] AI disruption risk
[industry] AI replacement automation
```

### Unit Economics

**Profitability:**
```
[TICKER] operating margin trend
[TICKER] free cash flow margin
[TICKER] rule of 40
[TICKER] gross margin subscription
```

**Efficiency:**
```
[TICKER] CAC payback period
[TICKER] sales efficiency
[TICKER] magic number SaaS
[TICKER] LTV CAC ratio
```

## Tranche-Level Research

When screening an entire vertical/tranche:

### Construction SaaS
```
construction SaaS companies 2025 2026
construction management software market share
[industry] software comparison
construction technology digital transformation
```

### Insurance SaaS
```
insurance core platform SaaS 2025 2026
P&C insurance software market leader
insurance cloud transformation
```

### Government/Public Sector
```
government SaaS public sector software
public sector cloud transformation 2025
GovTech 100 list 2026
```

### Life Sciences
```
life sciences SaaS CRM clinical
pharma software market share
FDA compliance SaaS requirements
```

### Financial Close/CFO Suite
```
financial close automation SaaS
CFO software market share
record to report automation
```

## Temporal Search Patterns

**For Recent Data (last 30 days):**
Add year/quarter to queries:
```
[TICKER] Q4 2025 earnings
[TICKER] January 2026 news
[TICKER] 2026 guidance
```

**For Trend Analysis:**
Compare across time periods:
```
[TICKER] NRR 2023 2024 2025 trend
[TICKER] growth rate history
[TICKER] margin expansion
```

**For Forward-Looking Data:**
```
[TICKER] 2026 guidance outlook
[TICKER] analyst estimates forecast
[TICKER] long-term target model
```

## Red Flag Detection Queries

When something seems too good to be true, search for problems:

```
[TICKER] concerns risks
[TICKER] bear case
[TICKER] short thesis
[TICKER] accounting issues
[TICKER] customer complaints
[TICKER] churn problems
[TICKER] competitive threat
[TICKER] management turnover
```

## Source Quality Hierarchy

**Tier 1 (Most Reliable):**
- SEC filings (10-K, 10-Q, 8-K)
- Company earnings calls/transcripts
- Company investor presentations

**Tier 2 (Reliable with Verification):**
- Major financial news (Reuters, Bloomberg, WSJ)
- Analyst reports from major banks
- Industry research firms (Gartner, Forrester)

**Tier 3 (Directional Only):**
- Trade publications
- Company blogs/press releases
- Investor forums (use for sentiment, not facts)

**Avoid:**
- SEO-driven content mills
- Undated analysis
- Sources without clear methodology

## Query Refinement Patterns

**If initial search yields poor results:**

1. **Broaden:** Remove specific terms
   - From: `[TICKER] Q4 2025 NRR guidance`
   - To: `[TICKER] retention rate 2025`

2. **Use synonyms:**
   - NRR → "dollar-based retention" → "net retention"
   - Churn → "attrition" → "customer loss"

3. **Add context:**
   - `[TICKER] [metric]` → `[TICKER] [metric] earnings call`

4. **Try competitor comparison:**
   - If can't find data directly, search for industry benchmarks or competitor comparisons that mention the target company

## CLI Tools vs Web Search

**Use CLI tools for real-time market data instead of web searches.**

| Data Type | Method | Command |
|-----------|--------|---------|
| Current price | CLI | `quote [TICKER]` |
| P/E, P/S, market cap | CLI | `stock [TICKER]` |
| 52-week range | CLI | `stock [TICKER]` |
| FCF (current) | CLI | `stock [TICKER]` |
| Analyst targets | CLI | `stock [TICKER]` |
| Market overview | CLI | `market` |
| NRR/GRR | Web search | `[TICKER] NRR retention` |
| Growth guidance | Web search | `[TICKER] Q4 2025 guidance` |
| Competitive dynamics | Web search | `[TICKER] vs [competitor]` |
| AI impact | Web search | `[TICKER] AI product revenue` |

**Example Workflow:**
```bash
# 1. Quick screen of candidates
quote [TICKER1] [TICKER2] [TICKER3] [TICKER4]

# 2. Deep dive on promising ones
stock [TICKER1]
stock [TICKER2]

# 3. Web search for qualitative data
# Search: "[TICKER] NRR retention 2025"
# Search: "[TICKER] AI [product] monetization"
```

## Data Freshness Rules

| Metric Type | Acceptable Age | Source |
|------------|----------------|--------|
| Stock price | Same day | CLI `quote` |
| Valuation multiples | Same day | CLI `stock` |
| Guidance | Current quarter | Web search |
| Retention metrics | Most recent quarter | Web search |
| Market share | Last 12 months | Web search |
| Competitive dynamics | Last 6 months | Web search |
| Industry trends | Last 12 months | Web search |

**Always note the date of data sources in analysis.**
