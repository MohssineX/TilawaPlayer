import logging
import os

SEPARATOR = "=" * 50
LOG_ENABLED = False

try:
    LOG_PATH = os.path.join(os.path.dirname(os.path.abspath(__file__)), "log.log")

    logging.basicConfig(
        filename=LOG_PATH,
        level=logging.ERROR,
        format=f"\n{SEPARATOR}\n\n%(asctime)s | %(levelname)s | %(message)s",
        encoding="utf-8",
    )
    LOG_ENABLED = True

except Exception:
    pass

def log_error():
    if LOG_ENABLED:
        logging.exception("Error")
