from distutils.util import strtobool
from os import getenv, environ
from logging import DEBUG, WARNING, INFO, CRITICAL

LOCAL_DEV = bool(strtobool(getenv('LOCAL_DEV', default="False")))
GOOGLE_PROJECT_ID = getenv('GOOGLE_PROJECT_ID')

LOG_LEVEL = {
    "DEBUG":    DEBUG,
    "INFO":     INFO,
    "WARNING":  WARNING,
    "CRITICAL": CRITICAL,
    None:       DEBUG,
}[getenv("LOG_LEVEL")]
