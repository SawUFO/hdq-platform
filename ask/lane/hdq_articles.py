"""HDQ reporting lane: HDQ's own published articles and charts, kept apart from primary evidence.

Builds/refreshes two tables in the v2 index:
  hdq_items  one row per article or chart (memory, follow-ups, links; never evidence)
  hdq_fts    full-text index over them (separate from the evidence index by design)

Source: the English daily SQL files in SawUFO/hdq-platform scripts/daily/ (the same files
Ground Zero reads for its 14-day look-back). Eligibility = publication time (Toronto).
"""
import glob
import hashlib
import html
import json
import os
import re
import sqlite3
import sys
from datetime import datetime
from zoneinfo import ZoneInfo

TORONTO = ZoneInfo("America/Toronto")
TAG = re.compile(r"<[^>]+>")
SCRIPT = re.compile(r"<script\b.*?</script>", re.S | re.I)
STYLE = re.compile(r"<style\b.*?</style>", re.S | re.I)
SPAN = re.compile(r"<span[^>]*>(.*?)</span>", re.S)
PAIRS = re.compile(r"\[\s*\[\s*[\"'][^\]]{1,80}?,\s*-?[\d.]+(?:\s*,\s*-?[\d.]+)*\s*\](?:\s*,\s*\[[^\]]{1,120}\])*\s*\]")
NUMS = re.compile(r"\[\s*-?[\d.]+(?:\s*,\s*-?[\d.]+){2,}\s*\]")
LABELS = re.compile(r"\[\s*[\"'][^\"']{1,40}[\"'](?:\s*,\s*[\"'][^\"']{1,40}[\"']){2,}\s*\]")

DDL = """
CREATE TABLE IF NOT EXISTS hdq_items (
    id TEXT PRIMARY KEY, kind TEXT, slug TEXT, url TEXT, desk TEXT, article_type TEXT,
    published TEXT, eligible INTEGER, title TEXT, dek TEXT, key_numbers TEXT, summary TEXT,
    respond TEXT, prospect TEXT, chart_value TEXT, chart_label TEXT, chart_source TEXT,
    chart_note TEXT, chart_data TEXT, sources_text TEXT, tags TEXT, version TEXT
);
CREATE VIRTUAL TABLE IF NOT EXISTS hdq_fts USING fts5(
    title, body, context, tokenize="porter unicode61 remove_diacritics 2"
);
"""


def text(fragment, cap=None):
    s = SCRIPT.sub(" ", fragment or "")
    s = STYLE.sub(" ", s)
    s = html.unescape(TAG.sub(" ", s))
    s = re.sub(r"\s+", " ", s).strip()
    return s[:cap] if cap else s


def eligible(published):
    t = datetime.fromisoformat(published if "T" in published else published + "T06:00:00")
    if t.tzinfo is None:
        t = t.replace(tzinfo=TORONTO)
    return int(t.timestamp())


def load_articles(platform_root):
    db = sqlite3.connect(":memory:")
    scripts = os.path.join(platform_root, "scripts")
    db.executescript(open(os.path.join(scripts, "schema.sql"), encoding="utf-8").read())
    for migration in ("migrate-add-sources.sql", "migrate-add-caption.sql"):
        db.executescript(open(os.path.join(scripts, migration), encoding="utf-8").read())
    for path in sorted(glob.glob(os.path.join(scripts, "daily", "*.sql"))):
        if path.endswith("-fr.sql"):
            continue
        db.executescript(open(path, encoding="utf-8").read())
    db.row_factory = sqlite3.Row
    return db.execute("SELECT * FROM articles ORDER BY published_at").fetchall()


def charts_in(body):
    out = []
    for n, m in enumerate(re.finditer(r'<div class="hdq-chart">', body or "")):
        chunk = body[m.start(): m.start() + 40000]
        end = chunk.find("</script>")
        head = chunk[: chunk.find("<script")] if "<script" in chunk else chunk[:3000]
        spans = [text(s) for s in SPAN.findall(head)]
        script = chunk[:end] if end > 0 else ""
        after = text(chunk[end: end + 2500]) if end > 0 else ""
        data = PAIRS.findall(script) or []
        data += NUMS.findall(script)[:3] + LABELS.findall(script)[:2]
        source_line = after.split("|")[0].strip()[:240] if "hdq.ca" in after[:400] else ""
        note = after[len(source_line):].replace("| hdq.ca", "").strip()[:400] if source_line else after[:300]
        out.append({
            "n": n + 1,
            "title": spans[0] if spans else "",
            "value": spans[1] if len(spans) > 1 else "",
            "label": " · ".join(spans[2:4]) if len(spans) > 2 else "",
            "source": source_line,
            "note": note,
            "data": " ".join(d[:400] for d in data)[:1200],
        })
    return out


def refresh(index_path, platform_root):
    db = sqlite3.connect(index_path)
    db.executescript(DDL)
    db.execute("DELETE FROM hdq_items")
    db.execute("DELETE FROM hdq_fts")
    articles = load_articles(platform_root)
    n_charts = 0
    for a in articles:
        slug, published = a["slug"], a["published_at"]
        url = "https://hdq.ca/" + slug.strip("/")
        body_text = text(a["body_html"])
        summary = text(a["brief_html"], 1200) or body_text[:1200]
        tags = a["tags"] or ""
        version = hashlib.sha256((a["title"] + (a["body_html"] or "")).encode()).hexdigest()[:16]
        row = {
            "id": "hdq-article:" + slug, "kind": "article", "slug": slug, "url": url, "desk": a["desk"],
            "article_type": a["article_type"], "published": published, "eligible": eligible(published),
            "title": a["title"], "dek": a["dek"] or "", "key_numbers": text(a["key_numbers"], 1200),
            "summary": summary, "respond": text(a["respond_html"], 1500), "prospect": text(a["prospect_html"], 1500),
            "chart_value": "", "chart_label": "", "chart_source": "", "chart_note": "", "chart_data": "",
            "sources_text": text(a["sources_text"], 1500), "tags": tags, "version": version,
        }
        db.execute("INSERT INTO hdq_items VALUES (%s)" % ",".join("?" * len(row)), list(row.values()))
        rowid = db.execute("SELECT rowid FROM hdq_items WHERE id=?", (row["id"],)).fetchone()[0]
        db.execute("INSERT INTO hdq_fts(rowid,title,body,context) VALUES (?,?,?,?)", (
            rowid, a["title"] + " " + row["dek"],
            " ".join([summary, row["key_numbers"], body_text[:3000]]),
            f"hdq reporting article {a['desk']} {a['article_type']} {tags}"))
        for c in charts_in(a["body_html"]):
            n_charts += 1
            crow = dict(row, id=f"hdq-chart:{slug}#{c['n']}", kind="chart", title=c["title"] or a["title"],
                        dek=a["title"], key_numbers="", summary=c["note"], respond="", prospect="",
                        chart_value=c["value"], chart_label=c["label"], chart_source=c["source"],
                        chart_note=c["note"], chart_data=c["data"], url=url)
            db.execute("INSERT INTO hdq_items VALUES (%s)" % ",".join("?" * len(crow)), list(crow.values()))
            rowid = db.execute("SELECT rowid FROM hdq_items WHERE id=?", (crow["id"],)).fetchone()[0]
            db.execute("INSERT INTO hdq_fts(rowid,title,body,context) VALUES (?,?,?,?)", (
                rowid, crow["title"] + " " + c["label"],
                " ".join([c["value"], c["note"], c["source"], a["title"]]),
                f"hdq reporting chart {a['desk']} {tags}"))
    db.execute("INSERT OR REPLACE INTO meta VALUES ('hdq_refreshed', ?)", (datetime.now(TORONTO).isoformat(),))
    db.commit()
    db.execute("INSERT INTO hdq_fts(hdq_fts) VALUES ('optimize')")
    db.commit()
    return {"articles": len(articles), "charts": n_charts}


if __name__ == "__main__":
    print(json.dumps(refresh(sys.argv[1], sys.argv[2])))
