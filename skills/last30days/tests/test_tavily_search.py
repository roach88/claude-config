"""Tests for tavily_search module."""

import sys
import unittest
from pathlib import Path

# Add scripts directory to path
sys.path.insert(0, str(Path(__file__).parent.parent / "scripts"))

from lib.tavily_search import (
    _extract_subreddit_from_url,
    _is_reddit_thread,
    _extract_date_from_tavily,
    _parse_tavily_reddit_results,
    _parse_tavily_web_results,
)


class TestExtractSubredditFromUrl(unittest.TestCase):
    """Tests for _extract_subreddit_from_url."""

    def test_standard_thread_url(self):
        url = "https://www.reddit.com/r/ClaudeAI/comments/abc123/some_title/"
        self.assertEqual(_extract_subreddit_from_url(url), "ClaudeAI")

    def test_old_reddit_url(self):
        url = "https://old.reddit.com/r/programming/comments/xyz789/title/"
        self.assertEqual(_extract_subreddit_from_url(url), "programming")

    def test_no_subreddit(self):
        url = "https://www.reddit.com/user/someuser/"
        self.assertEqual(_extract_subreddit_from_url(url), "")

    def test_non_reddit_url(self):
        url = "https://example.com/r/fake/comments/abc/"
        self.assertEqual(_extract_subreddit_from_url(url), "")

    def test_subreddit_with_underscores(self):
        url = "https://www.reddit.com/r/machine_learning/comments/abc/title/"
        self.assertEqual(_extract_subreddit_from_url(url), "machine_learning")


class TestIsRedditThread(unittest.TestCase):
    """Tests for _is_reddit_thread."""

    def test_thread_url(self):
        url = "https://www.reddit.com/r/ClaudeAI/comments/abc123/title/"
        self.assertTrue(_is_reddit_thread(url))

    def test_subreddit_page(self):
        url = "https://www.reddit.com/r/ClaudeAI/"
        self.assertFalse(_is_reddit_thread(url))

    def test_wiki_page(self):
        url = "https://www.reddit.com/r/ClaudeAI/wiki/index"
        self.assertFalse(_is_reddit_thread(url))

    def test_user_profile(self):
        url = "https://www.reddit.com/user/someuser"
        self.assertFalse(_is_reddit_thread(url))

    def test_search_page(self):
        url = "https://www.reddit.com/r/ClaudeAI/search?q=test"
        self.assertFalse(_is_reddit_thread(url))


class TestExtractDateFromTavily(unittest.TestCase):
    """Tests for _extract_date_from_tavily."""

    def test_iso_date_with_time(self):
        result = {"published_date": "2026-01-15T00:00:00Z"}
        self.assertEqual(_extract_date_from_tavily(result), "2026-01-15")

    def test_date_only(self):
        result = {"published_date": "2026-02-10"}
        self.assertEqual(_extract_date_from_tavily(result), "2026-02-10")

    def test_publishedDate_camelcase(self):
        result = {"publishedDate": "2026-01-20T12:30:00Z"}
        self.assertEqual(_extract_date_from_tavily(result), "2026-01-20")

    def test_no_date(self):
        result = {"title": "Some title", "url": "https://example.com"}
        self.assertIsNone(_extract_date_from_tavily(result))

    def test_empty_date(self):
        result = {"published_date": ""}
        self.assertIsNone(_extract_date_from_tavily(result))


class TestParseTavilyRedditResults(unittest.TestCase):
    """Tests for _parse_tavily_reddit_results."""

    def test_parses_valid_thread(self):
        results = [{
            "title": "Claude Code tips and tricks",
            "url": "https://www.reddit.com/r/ClaudeAI/comments/abc123/claude_code_tips/",
            "content": "Here are some great tips for using Claude Code...",
            "score": 0.85,
            "published_date": "2026-02-01",
        }]
        items = _parse_tavily_reddit_results(results)
        self.assertEqual(len(items), 1)
        self.assertEqual(items[0]["subreddit"], "ClaudeAI")
        self.assertEqual(items[0]["title"], "Claude Code tips and tricks")
        self.assertEqual(items[0]["relevance"], 0.85)
        self.assertEqual(items[0]["date"], "2026-02-01")
        self.assertEqual(items[0]["id"], "R1")

    def test_filters_non_thread_urls(self):
        results = [
            {
                "title": "ClaudeAI subreddit",
                "url": "https://www.reddit.com/r/ClaudeAI/",
                "content": "Subreddit page",
                "score": 0.9,
            },
            {
                "title": "Actual thread",
                "url": "https://www.reddit.com/r/ClaudeAI/comments/abc123/title/",
                "content": "Thread content",
                "score": 0.8,
            },
        ]
        items = _parse_tavily_reddit_results(results)
        self.assertEqual(len(items), 1)
        self.assertEqual(items[0]["title"], "Actual thread")

    def test_deduplicates_by_url(self):
        results = [
            {
                "title": "Thread v1",
                "url": "https://www.reddit.com/r/ClaudeAI/comments/abc123/title/",
                "content": "Content 1",
                "score": 0.8,
            },
            {
                "title": "Thread v2",
                "url": "https://www.reddit.com/r/ClaudeAI/comments/abc123/title/",
                "content": "Content 2",
                "score": 0.9,
            },
        ]
        items = _parse_tavily_reddit_results(results)
        self.assertEqual(len(items), 1)

    def test_empty_results(self):
        self.assertEqual(_parse_tavily_reddit_results([]), [])

    def test_missing_url(self):
        results = [{"title": "No URL", "content": "stuff"}]
        self.assertEqual(_parse_tavily_reddit_results(results), [])

    def test_relevance_clamping(self):
        results = [{
            "title": "Thread",
            "url": "https://www.reddit.com/r/test/comments/abc/title/",
            "content": "Content",
            "score": 1.5,  # Over 1.0
        }]
        items = _parse_tavily_reddit_results(results)
        self.assertEqual(items[0]["relevance"], 1.0)


class TestParseTavilyWebResults(unittest.TestCase):
    """Tests for _parse_tavily_web_results."""

    def test_parses_valid_result(self):
        results = [{
            "title": "Blog post about AI",
            "url": "https://blog.example.com/ai-trends",
            "content": "AI is transforming the industry...",
            "score": 0.75,
            "published_date": "2026-02-05",
        }]
        items = _parse_tavily_web_results(results)
        self.assertEqual(len(items), 1)
        self.assertEqual(items[0]["source_domain"], "blog.example.com")
        self.assertEqual(items[0]["title"], "Blog post about AI")
        self.assertEqual(items[0]["date"], "2026-02-05")
        self.assertEqual(items[0]["date_confidence"], "med")

    def test_filters_old_dates(self):
        results = [{
            "title": "Old post",
            "url": "https://example.com/old",
            "content": "Old content",
            "score": 0.8,
            "published_date": "2025-01-01",
        }]
        items = _parse_tavily_web_results(
            results, from_date="2026-01-15", to_date="2026-02-14"
        )
        self.assertEqual(len(items), 0)

    def test_keeps_undated_items(self):
        results = [{
            "title": "No date post",
            "url": "https://example.com/nodated",
            "content": "Some content",
            "score": 0.6,
        }]
        items = _parse_tavily_web_results(results)
        self.assertEqual(len(items), 1)
        self.assertIsNone(items[0]["date"])
        self.assertEqual(items[0]["date_confidence"], "low")

    def test_strips_www_from_domain(self):
        results = [{
            "title": "Test",
            "url": "https://www.example.com/page",
            "content": "Content",
            "score": 0.5,
        }]
        items = _parse_tavily_web_results(results)
        self.assertEqual(items[0]["source_domain"], "example.com")

    def test_deduplicates_by_url(self):
        results = [
            {
                "title": "Page v1",
                "url": "https://example.com/page",
                "content": "Content 1",
                "score": 0.8,
            },
            {
                "title": "Page v2",
                "url": "https://example.com/page",
                "content": "Content 2",
                "score": 0.9,
            },
        ]
        items = _parse_tavily_web_results(results)
        self.assertEqual(len(items), 1)

    def test_filters_future_dates(self):
        results = [{
            "title": "Future post",
            "url": "https://example.com/future",
            "content": "Future content",
            "score": 0.8,
            "published_date": "2027-01-01",
        }]
        items = _parse_tavily_web_results(
            results, from_date="2026-01-15", to_date="2026-02-14"
        )
        self.assertEqual(len(items), 0)

    def test_id_numbering(self):
        results = [
            {"title": "A", "url": "https://a.com/1", "content": "a", "score": 0.5},
            {"title": "B", "url": "https://b.com/2", "content": "b", "score": 0.5},
            {"title": "C", "url": "https://c.com/3", "content": "c", "score": 0.5},
        ]
        items = _parse_tavily_web_results(results)
        self.assertEqual([i["id"] for i in items], ["W1", "W2", "W3"])


if __name__ == "__main__":
    unittest.main()
