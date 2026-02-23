"""Tavily Search API client for Reddit and web discovery."""

import re
import sys
from typing import Any, Dict, List, Optional
from urllib.parse import urlparse

from . import http


TAVILY_SEARCH_URL = "https://api.tavily.com/search"

# Depth configurations: max_results per query
DEPTH_CONFIG = {
    "quick": 10,
    "default": 20,
    "deep": 40,
}


def _log_error(msg: str):
    """Log error to stderr."""
    sys.stderr.write(f"[TAVILY ERROR] {msg}\n")
    sys.stderr.flush()


def _log_info(msg: str):
    """Log info to stderr."""
    sys.stderr.write(f"[TAVILY] {msg}\n")
    sys.stderr.flush()


def _tavily_request(
    api_key: str,
    query: str,
    max_results: int = 20,
    include_domains: Optional[List[str]] = None,
    exclude_domains: Optional[List[str]] = None,
    days: int = 30,
    timeout: int = 60,
) -> Dict[str, Any]:
    """Make a request to Tavily Search API.

    Args:
        api_key: Tavily API key
        query: Search query
        max_results: Maximum results to return
        include_domains: Only return results from these domains
        exclude_domains: Exclude results from these domains
        days: Limit results to the last N days
        timeout: Request timeout in seconds

    Returns:
        Raw Tavily API response

    Raises:
        http.HTTPError: On request failure
    """
    payload = {
        "api_key": api_key,
        "query": query,
        "max_results": max_results,
        "include_answer": False,
        "days": days,
    }

    if include_domains:
        payload["include_domains"] = include_domains
    if exclude_domains:
        payload["exclude_domains"] = exclude_domains

    headers = {
        "Content-Type": "application/json",
    }

    http.log(f"Tavily search: {query} (max_results={max_results}, days={days})")
    return http.post(TAVILY_SEARCH_URL, payload, headers=headers, timeout=timeout)


def _extract_subreddit_from_url(url: str) -> str:
    """Extract subreddit name from a Reddit URL.

    Args:
        url: Reddit URL (e.g. https://www.reddit.com/r/ClaudeAI/comments/...)

    Returns:
        Subreddit name (without r/), or empty string if not found
    """
    match = re.search(r'reddit\.com/r/([^/]+)', url)
    if match:
        return match.group(1)
    return ""


def _is_reddit_thread(url: str) -> bool:
    """Check if a Reddit URL is an actual thread (has /comments/).

    Filters out subreddit pages, wiki pages, user profiles, etc.
    """
    return "/comments/" in url and "/r/" in url


def _extract_date_from_tavily(result: Dict[str, Any]) -> Optional[str]:
    """Extract a date from Tavily result metadata.

    Tavily may include a `published_date` field or date in the content.

    Returns:
        Date string in YYYY-MM-DD format, or None
    """
    # Check published_date field (Tavily sometimes includes this)
    pub_date = result.get("published_date") or result.get("publishedDate")
    if pub_date:
        # Tavily dates can be ISO format: "2026-01-15T00:00:00Z" or "2026-01-15"
        match = re.match(r'^(\d{4}-\d{2}-\d{2})', str(pub_date))
        if match:
            return match.group(1)

    return None


def _parse_tavily_reddit_results(
    results: List[Dict[str, Any]],
    id_prefix: str = "R",
) -> List[Dict[str, Any]]:
    """Parse Tavily results into Reddit item dicts.

    Matches the format returned by openai_reddit.parse_reddit_response():
    {id, title, url, subreddit, date, why_relevant, relevance}

    Args:
        results: Tavily result objects
        id_prefix: Prefix for item IDs

    Returns:
        List of Reddit item dicts
    """
    items = []
    seen_urls = set()

    for i, result in enumerate(results):
        url = result.get("url", "")
        if not url:
            continue

        # Only keep actual thread URLs
        if not _is_reddit_thread(url):
            continue

        # Normalize URL for dedup
        url_key = url.lower().rstrip("/")
        if url_key in seen_urls:
            continue
        seen_urls.add(url_key)

        subreddit = _extract_subreddit_from_url(url)
        title = result.get("title", "").strip()
        content = result.get("content", "").strip()
        date = _extract_date_from_tavily(result)

        # Tavily score is 0-1 relevance
        relevance = result.get("score", 0.5)
        try:
            relevance = min(1.0, max(0.0, float(relevance)))
        except (TypeError, ValueError):
            relevance = 0.5

        # Build why_relevant from content snippet
        why_relevant = content[:150] if content else ""

        items.append({
            "id": f"{id_prefix}{len(items)+1}",
            "title": title,
            "url": url,
            "subreddit": subreddit,
            "date": date,
            "why_relevant": why_relevant,
            "relevance": relevance,
        })

    return items


def _parse_tavily_web_results(
    results: List[Dict[str, Any]],
    from_date: str = "",
    to_date: str = "",
) -> List[Dict[str, Any]]:
    """Parse Tavily results into WebSearch item dicts.

    Matches the format returned by websearch.parse_websearch_results():
    {id, title, url, source_domain, snippet, date, date_confidence, relevance}

    Args:
        results: Tavily result objects
        from_date: Start date for filtering
        to_date: End date for filtering

    Returns:
        List of web item dicts
    """
    items = []
    seen_urls = set()

    for i, result in enumerate(results):
        url = result.get("url", "")
        if not url:
            continue

        # Normalize for dedup
        url_key = url.lower().rstrip("/")
        if url_key in seen_urls:
            continue
        seen_urls.add(url_key)

        title = result.get("title", "").strip()
        content = result.get("content", "").strip()

        if not title and not content:
            continue

        # Extract domain
        try:
            parsed = urlparse(url)
            domain = parsed.netloc.lower()
            if domain.startswith("www."):
                domain = domain[4:]
        except Exception:
            domain = ""

        # Extract date
        date = _extract_date_from_tavily(result)
        date_confidence = "low"

        if date:
            date_confidence = "med"
            # Filter out dates outside range
            if from_date and date < from_date:
                continue
            if to_date and date > to_date:
                continue

        # Tavily score is 0-1 relevance
        relevance = result.get("score", 0.5)
        try:
            relevance = min(1.0, max(0.0, float(relevance)))
        except (TypeError, ValueError):
            relevance = 0.5

        items.append({
            "id": f"W{len(items)+1}",
            "title": title[:200],
            "url": url,
            "source_domain": domain,
            "snippet": content[:500],
            "date": date,
            "date_confidence": date_confidence,
            "relevance": relevance,
            "why_relevant": "",
        })

    return items


def search_reddit(
    api_key: str,
    topic: str,
    from_date: str,
    to_date: str,
    depth: str = "default",
) -> List[Dict[str, Any]]:
    """Search Reddit via Tavily API.

    Runs 2-3 query variants for better coverage (matching the OpenAI path's
    retry behavior). Returns dicts matching openai_reddit.parse_reddit_response()
    format so downstream enrichment still works.

    Args:
        api_key: Tavily API key
        topic: Search topic
        from_date: Start date (YYYY-MM-DD)
        to_date: End date (YYYY-MM-DD)
        depth: Research depth - "quick", "default", or "deep"

    Returns:
        List of Reddit item dicts
    """
    max_results = DEPTH_CONFIG.get(depth, DEPTH_CONFIG["default"])

    # Build query variants for coverage
    queries = [
        f"{topic} site:reddit.com",
        f"reddit {topic}",
    ]
    if depth != "quick":
        # Third query with core subject for deeper search
        words = topic.split()
        core_words = [w for w in words if w.lower() not in
                      ('best', 'top', 'how', 'to', 'tips', 'for', 'the', 'of', 'in')]
        core = ' '.join(core_words[:3]) or topic
        if core.lower() != topic.lower():
            queries.append(f"{core} reddit discussion")

    all_items = []
    seen_urls = set()

    for query in queries:
        try:
            response = _tavily_request(
                api_key=api_key,
                query=query,
                max_results=max_results,
                include_domains=["reddit.com"],
                days=30,
            )

            results = response.get("results", [])
            parsed = _parse_tavily_reddit_results(results)

            # Merge, avoiding duplicates
            for item in parsed:
                url_key = item["url"].lower().rstrip("/")
                if url_key not in seen_urls:
                    seen_urls.add(url_key)
                    all_items.append(item)

        except http.HTTPError as e:
            _log_error(f"Tavily Reddit search failed for query '{query}': {e}")
        except Exception as e:
            _log_error(f"Tavily Reddit search error for query '{query}': {e}")

    # Re-number IDs sequentially
    for i, item in enumerate(all_items):
        item["id"] = f"R{i+1}"

    _log_info(f"Found {len(all_items)} Reddit threads via Tavily")
    return all_items


def search_web(
    api_key: str,
    topic: str,
    from_date: str,
    to_date: str,
    depth: str = "default",
) -> List[Dict[str, Any]]:
    """Search the web (excluding Reddit/X) via Tavily API.

    Returns dicts matching websearch.parse_websearch_results() format
    so they can be normalized into WebSearchItem objects.

    Args:
        api_key: Tavily API key
        topic: Search topic
        from_date: Start date (YYYY-MM-DD)
        to_date: End date (YYYY-MM-DD)
        depth: Research depth - "quick", "default", or "deep"

    Returns:
        List of web item dicts
    """
    max_results = DEPTH_CONFIG.get(depth, DEPTH_CONFIG["default"])

    try:
        response = _tavily_request(
            api_key=api_key,
            query=topic,
            max_results=max_results,
            exclude_domains=["reddit.com", "x.com", "twitter.com"],
            days=30,
        )

        results = response.get("results", [])
        items = _parse_tavily_web_results(results, from_date, to_date)

        _log_info(f"Found {len(items)} web results via Tavily")
        return items

    except http.HTTPError as e:
        _log_error(f"Tavily web search failed: {e}")
        raise
    except Exception as e:
        _log_error(f"Tavily web search error: {e}")
        raise
