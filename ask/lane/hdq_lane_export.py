#!/usr/bin/env python3
"""Export HDQ's own articles and charts (the reporting lane) as hdq.json for the Ask HDQ worker."""
import json
import os
import sqlite3
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import hdq_articles  # noqa: E402


def cut(text, n):
    text = " ".join(str(text or "").split())
    return text if len(text) <= n else text[: n - 1] + "…"


def export(platform_root, out):
    with tempfile.TemporaryDirectory() as tmp:
        path = os.path.join(tmp, "lane.sqlite")
        sqlite3.connect(path).execute("CREATE TABLE meta (key TEXT PRIMARY KEY, value TEXT)").connection.commit()
        counts = hdq_articles.refresh(path, platform_root)
        db = sqlite3.connect(path)
        db.row_factory = sqlite3.Row
        items = []
        for r in db.execute("SELECT * FROM hdq_items ORDER BY published DESC"):
            items.append({
                "id": r["id"], "kind": r["kind"], "url": r["url"], "desk": r["desk"], "published": r["published"],
                "title": cut(r["title"], 200), "dek": cut(r["dek"], 280),
                "key_numbers": cut(r["key_numbers"], 280), "client_talk": cut(r["respond"], 280),
                "chart_value": cut(r["chart_value"], 120), "chart_label": cut(r["chart_label"], 160),
                "chart_source": cut(r["chart_source"], 160), "tags": cut(r["tags"], 160),
            })
    with open(out, "w", encoding="utf-8") as fh:
        json.dump({"label": "HDQ reporting", "items": items}, fh, ensure_ascii=False)
    return counts


if __name__ == "__main__":
    print(json.dumps(export(sys.argv[1], sys.argv[2])))
