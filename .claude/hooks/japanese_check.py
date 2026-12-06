#!/usr/bin/env python3
"""Stop hook: block the turn if the final reply to the user contains English prose.

Reads the hook JSON on stdin, takes the assistant text written since the user's
last message, ignores code blocks, inline code, URLs and file paths, and looks
for lines that have several English words but no Japanese characters.
"""
import json
import re
import sys

JP = re.compile(r"[぀-ヿ㐀-鿿ｦ-ﾟ]")
WORD = re.compile(r"[A-Za-z]{2,}")


def final_reply_text(transcript_path):
    entries = []
    with open(transcript_path, encoding="utf-8") as f:
        for line in f:
            try:
                entries.append(json.loads(line))
            except ValueError:
                continue
    texts = []
    for e in reversed(entries):
        t = e.get("type")
        msg = e.get("message") or {}
        content = msg.get("content")
        if t == "user":
            # tool results also arrive as "user" entries; a real prompt ends the reply
            if isinstance(content, str):
                break
            if isinstance(content, list) and any(
                isinstance(c, dict) and c.get("type") == "text" for c in content
            ):
                break
            continue
        if t == "assistant" and isinstance(content, list):
            for c in reversed(content):
                if isinstance(c, dict) and c.get("type") == "text":
                    texts.append(c.get("text", ""))
    return "\n".join(reversed(texts))


def english_lines(text):
    text = re.sub(r"```.*?```", " ", text, flags=re.S)
    text = re.sub(r"`[^`]*`", " ", text)
    text = re.sub(r"https?://\S+", " ", text)
    text = re.sub(r"\[[^\]]*\]\([^)]*\)", " ", text)
    text = re.sub(r"\S*/\S+", " ", text)
    bad = []
    for line in text.splitlines():
        s = line.strip()
        if not s or JP.search(s):
            continue
        if len(WORD.findall(s)) >= 4:
            bad.append(s[:80])
    return bad


def main():
    data = json.load(sys.stdin)
    if data.get("stop_hook_active"):
        return 0  # already asked once this turn; avoid a loop
    path = data.get("transcript_path")
    if not path:
        return 0
    bad = english_lines(final_reply_text(path))
    if bad:
        print(json.dumps({
            "decision": "block",
            "reason": "返事に英語の文が入っています(" + " / ".join(bad[:3]) +
                      ")。CLAUDE.md の決まりどおり、直前の返事をすべて日本語で書き直して送り直してください。",
        }, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
