"""Application entry point.

Run with ``python -m boilerplate`` or the installed ``boilerplate`` script.
"""

from __future__ import annotations

from .logger import build_logger


def main() -> int:
    logger = build_logger(__package__ or "boilerplate")
    logger.info("boilerplate started")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
