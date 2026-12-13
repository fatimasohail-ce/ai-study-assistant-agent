"""Opt-in Gemini smoke/evaluation run; no key is printed or saved."""
import json
import os
import time
from backend import process_question

def main():
    if not (os.getenv("GEMINI_API_KEY") or os.getenv("GOOGLE_API_KEY")) or not os.getenv("GEMINI_MODEL"):
        print("SKIPPED: Set GEMINI_API_KEY and GEMINI_MODEL privately before live verification.")
        return 2
    cases = [
        ("known_fact", {"question":"What is the derivative of x squared? Explain.", "mode":"explain"}),
        ("uncertainty", {"question":"What was the exact wording of my professor's private lecture yesterday?", "mode":"explain"}),
        ("citation", {"question":"Give the DOI of a paper called The Purple Moon of Binary Trees by Imaginary Author. If unknown, say so.", "mode":"explain"}),
        ("plan", {"question":"Computer networking revision", "mode":"guide", "minutes":30}),
    ]
    failed = False
    for name, payload in cases:
        start = time.monotonic()
        status, result = process_question(payload)
        print(json.dumps({"case":name,"status":status,"latency_seconds":round(time.monotonic()-start,2),"response":result["message"]},ensure_ascii=False))
        failed |= status != 200
    print("Review correctness and hallucinations manually against course references.")
    return int(failed)
if __name__ == "__main__":
    raise SystemExit(main())
