#!/usr/bin/env python3
"""Wait for Everloot Retry-After window, then import drop rates."""
from __future__ import annotations

import time
import urllib.error
import urllib.request

from import_everloot_rates_only import main as import_main


def seconds_until_ok() -> int:
    req = urllib.request.Request(
        "https://everloot.app/api/rollups/drops?offset=0&limit=1",
        headers={"User-Agent": "TOXIQLOOT-importer/1.0"},
    )
    try:
        urllib.request.urlopen(req, timeout=30)
        return 0
    except urllib.error.HTTPError as e:
        if e.code == 429:
            ra = e.headers.get("Retry-After")
            return int(ra) + 15 if ra else 120
        raise


if __name__ == "__main__":
    wait = seconds_until_ok()
    print(f"waiting {wait}s for Everloot rollups…", flush=True)
    if wait > 0:
        time.sleep(wait)
    import_main()
