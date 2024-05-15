import logging

from datetime import datetime
from sys import stdout

from pythonjsonlogger import jsonlogger
from google.cloud.logging_v2.handlers import structured_log

from .config import LOG_LEVEL, GOOGLE_PROJECT_ID


def build_logger(name: str) -> logging.Logger:

    logger = logging.getLogger(str(name))
    logger.setLevel(LOG_LEVEL)

    if GOOGLE_PROJECT_ID is not None:
        logger.addHandler(
        structured_log.StructuredLogHandler(
        project_id=GOOGLE_PROJECT_ID, 
        stream=stdout))
    else:
        handler = logging.StreamHandler(stdout)
        handler.setLevel(LOG_LEVEL)
        formatter = CustomJsonFormatter(
            '%(timestamp)s %(level)s %(name)s %(message)s')
        handler.setFormatter(formatter)
        logger.addHandler(handler)
    return logger


class CustomJsonFormatter(jsonlogger.JsonFormatter):
    def add_fields(self, log_record, record, message_dict):
        super(CustomJsonFormatter, self).add_fields(
            log_record, record, message_dict)
        if not log_record.get('timestamp'):
            log_record['timestamp'] = datetime.utcnow().isoformat()
        if log_record.get('level'):
            log_record['level'] = log_record['level'].upper()
        else:
            log_record['level'] = record.levelname
