import sys
from logging import FileHandler
from typing import TYPE_CHECKING

from loguru import logger

if TYPE_CHECKING:
    from loguru import HandlerConfig

DEFAULT_FORMAT = (
    "<green>{time:YYYY-MM-DD HH:mm:ss.SSS}</green> | "
    "<level>{level: <8}</level> | "
    "<cyan>{name}</cyan>:<cyan>{function}</cyan>:<cyan>{line}</cyan> - "
    "<bold>{message}</bold> | "
    "{extra}"
)


FILE_HANDLER: "HandlerConfig" = {
    "sink": FileHandler("app.log"),
    "format": DEFAULT_FORMAT,
}


CONSOLE_HANDLER: "HandlerConfig" = {
    "sink": sys.stdout,
    "format": DEFAULT_FORMAT,
}


def setup_logging() -> None:
    logger.configure(handlers=[FILE_HANDLER, CONSOLE_HANDLER])
