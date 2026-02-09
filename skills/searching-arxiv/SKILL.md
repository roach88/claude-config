---
name: searching-arxiv
description: Searches academic papers on arXiv using the official API. Use for literature reviews, finding research papers, or academic sources. Triggers include "search arXiv", "find papers on", "academic research", "literature review", "recent publications in", "papers by [author]", or /searching-arxiv.
---

# Searching arXiv

Searches academic papers on arXiv using the official API for research and literature review.

**When to use this skill**:
- User asks to search for academic papers, research, or scientific literature
- User mentions arXiv explicitly
- Deep research mode needs academic sources for technical/scientific topics
- Literature review or citation discovery needed
- User wants recent publications in specific fields (cs, math, physics, etc.)

**Triggers**:
- Keywords: arXiv, academic paper, research paper, literature review, citation
- Commands: `/arxiv [query]`, mentions of paper search
- Integration: Automatically considered during `/sc:research` for academic topics

## arXiv API Query Construction

### Base URL
```
http://export.arxiv.org/api/query
```

### Core Parameters
- `search_query`: Search criteria (required)
- `start`: Starting index for pagination (default: 0)
- `max_results`: Number of results to return (max: 2000 per call, 30000 total)
- `sortBy`: `relevance`, `lastUpdatedDate`, `submittedDate`
- `sortOrder`: `ascending`, `descending`

### Search Field Prefixes

| Prefix | Field | Example |
|--------|-------|---------|
| `ti` | Title | `ti:quantum+computing` |
| `au` | Author | `au:feynman` |
| `abs` | Abstract | `abs:machine+learning` |
| `cat` | Category | `cat:cs.AI` |
| `co` | Comment | `co:published` |
| `jr` | Journal Reference | `jr:nature` |
| `rn` | Report Number | `rn:CERN-1234` |
| `all` | All fields | `all:neural+networks` |

### Boolean Operators
- `AND` - Both conditions must match: `au:lecun+AND+ti:deep+learning`
- `OR` - Either condition matches: `cat:cs.AI+OR+cat:cs.LG`
- `ANDNOT` - Exclude results: `ti:quantum+ANDNOT+ti:classical`

### Advanced Query Techniques

**Phrase Search** (use escaped quotes `%22`):
```
ti:%22large+language+models%22
```

**Grouped Expressions** (use escaped parentheses `%28`, `%29`):
```
au:hinton+AND+%28ti:neural+OR+ti:deep%29
```

**Date Range** (format: `[YYYYMMDDTTTT+TO+YYYYMMDDTTTT]` in GMT):
```
cat:cs.AI+AND+submittedDate:[202401010000+TO+202412312359]
```

**Category Search** (common categories):
- `cs.AI` - Artificial Intelligence
- `cs.LG` - Machine Learning
- `cs.CL` - Computation and Language
- `cs.CV` - Computer Vision
- `math.CO` - Combinatorics
- `physics.comp-ph` - Computational Physics
- `quant-ph` - Quantum Physics
- `stat.ML` - Machine Learning (stats)

### Response Format
- Atom 1.0 XML format
- Each entry contains: title, authors, summary (abstract), published date, updated date, categories, PDF/HTML links
- Parse XML to extract relevant fields

### Rate Limiting & Best Practices

**CRITICAL Rate Limits**:
- Maximum 2,000 results per request
- Maximum 30,000 total results via pagination
- **Required: 3-second delay between sequential API calls**
- Results stable until midnight (cache when possible)

**Query Optimization**:
- Queries returning >1,000 results should be narrowed
- Use specific categories and date ranges to limit scope
- Start with `max_results=10` for initial exploration
- Use pagination (`start` parameter) for browsing larger result sets

**Best Practices**:
- Test queries in browser first: `http://export.arxiv.org/api/query?search_query=...`
- URL encode spaces as `+`, quotes as `%22`, parentheses as `%28`/`%29`
- For bulk metadata: use OAI-PMH, not the API
- Cache results to avoid repeated identical queries

## Integration with Research Workflow

### Standalone Search
```
User: "Search arXiv for recent papers on transformers and attention mechanisms"

Process:
1. Construct query: cat:cs.LG+AND+ti:%22attention+mechanism%22+AND+submittedDate:[202401010000+TO+202412312359]
2. Request max_results=20, sortBy=submittedDate, sortOrder=descending
3. Parse Atom XML response
4. Present: Title, Authors, Abstract (truncated), Published Date, PDF link
5. Offer to retrieve full abstracts or PDFs for selected papers
```

### Research Mode Integration
```
User: /sc:research "How do transformer architectures handle long context?"

Deep Research Agent Phase 1 (Discovery):
- Delegates to arxiv-search skill for academic sources
- Query: cat:cs.CL+AND+%28ti:transformer+OR+abs:transformer%29+AND+%28ti:%22long+context%22+OR+abs:%22long+context%22%29
- Adds arXiv papers to source pool alongside web search results
- Scores academic papers highly in authority evaluation (tier 1 sources)

Deep Research Agent Phase 3 (Extraction):
- For selected arXiv papers, fetch full abstract
- Optionally download PDF for deeper analysis
- Extract citations and follow-up papers
```

## Output Format

### Search Results Presentation
```markdown
## arXiv Search Results: [query description]

**Query**: `[actual API query]`
**Results**: [N] papers found, showing top [M]

---

### 1. [Paper Title]
**Authors**: [Author list]
**Published**: [Date] | **Updated**: [Date]
**Categories**: [Primary] (also: [secondary categories])
**Abstract**: [First 200 chars]...
**Links**: [PDF](url) | [Abstract](url)
**arXiv ID**: [ID]

### 2. [Paper Title]
...

---

**Actions**:
- Retrieve full abstract: Specify paper number
- Download PDF: Specify paper number
- Refine search: Modify query parameters
- Export citations: BibTeX format
```

### Integration with Memory
When research mode uses arXiv papers, store to memory:
```
write_memory("arxiv_sources_[topic]", {
  query: "original query",
  papers: [
    {id, title, authors, relevance_score, key_insights}
  ]
})
```

## Example Queries

### Find recent AI papers
```
cat:cs.AI+AND+submittedDate:[202410010000+TO+202412312359]&sortBy=submittedDate&sortOrder=descending&max_results=20
```

### Author-specific search
```
au:bengio+AND+cat:cs.LG&sortBy=submittedDate&sortOrder=descending&max_results=15
```

### Topic + time range
```
ti:%22graph+neural+networks%22+AND+submittedDate:[202301010000+TO+202312312359]&max_results=30
```

### Multi-category search
```
%28cat:cs.LG+OR+cat:stat.ML%29+AND+abs:reinforcement&sortBy=relevance&max_results=25
```

### Exclude specific terms
```
ti:quantum+ANDNOT+ti:classical+AND+cat:quant-ph&max_results=20
```

## Error Handling

**No results found**:
- Suggest broader query (fewer constraints)
- Check category spelling
- Try `all:` instead of specific field prefixes

**Too many results (>1000)**:
- Add date range constraint
- Narrow category
- Add more specific title/abstract terms
- Use phrase search for exact matching

**Rate limit hit**:
- Implement 3-second delay between calls
- Cache previous results
- Reduce max_results per page

**XML parsing errors**:
- Validate response status
- Handle malformed entries gracefully
- Log errors for debugging

## Tool Selection Decision

**Use arXiv search when**:
- Academic/peer-reviewed sources needed
- Technical research in CS, physics, math domains
- Recent publications required (arXiv often pre-publication)
- Citation discovery and literature review
- Author-specific research needed

**Don't use arXiv when**:
- Non-academic content (use Tavily)
- Business/market research (use Tavily)
- Implementation guides (use Context7)
- General knowledge (use native Claude)
- Social sciences, humanities (consider other sources)

## Skill Fit Analysis

This skill complements the existing skill ecosystem:

**Research Workflow Enhancement**:
- **deep-research-agent**: arXiv provides tier-1 academic sources for Phase 1 (Discovery)
- **Tavily**: Web search for general sources; arXiv for academic sources
- **Context7**: Official documentation; arXiv for research papers

**Knowledge Capture**:
- **memory**: Store frequently accessed papers and search patterns
- **granola**: Meeting notes may reference papers; arXiv retrieves them

**Content Processing**:
- **ocr**: Extract text from paper PDFs
- **document-editor**: Cite papers in technical documentation

**Integration Example**:
```
User: /sc:research "State of the art in graph neural networks for molecular property prediction"

Workflow:
1. Deep-research-agent activates
2. Phase 1: Delegates to both:
   - Tavily: Web search for general overview, tutorials, implementations
   - arXiv: Academic papers via cat:cs.LG+AND+%28ti:%22graph+neural%22+OR+abs:%22graph+neural%22%29+AND+%28ti:molecular+OR+abs:molecular%29
3. Authority scoring: arXiv papers get tier-1 (9-10), web tutorials get tier-2/3
4. Phase 3: Extract top arXiv papers (full abstracts + PDFs)
5. Phase 6: Synthesis includes both practical guides and academic foundations
6. Memory: Store key papers for future reference
```

This skill fills the academic source gap in the research toolkit, ensuring comprehensive literature coverage for technical/scientific topics.
