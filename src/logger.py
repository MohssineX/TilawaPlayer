# mimi is a nice cat
# github : https://github.com/MohssineX
# Copyright (C) 2026 Mohssine <https://github.com/MohssineX>
# SPDX-License-Identifier: GPL-3.0-only

#  logger.py

import logging
import os

try:

    SEPARATOR = "=" * 50

    LOG_PATH = os.path.join(os.path.dirname(os.path.abspath(__file__)), "log.log")

    logging.basicConfig(
        filename=LOG_PATH,
        level=logging.ERROR,
        format=f"\n{SEPARATOR}\n\n%(asctime)s | %(levelname)s | %(message)s",
        encoding="utf-8",
    )

    def log_error():
        logging.exception("Error")

except Exception:
    pass
