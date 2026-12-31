# SPDX-License-Identifier: GPL-3.0-or-later
#
#  Copyright (C) 2026  Asep5K
#

__version__ = '0.0.3'
from .anikoto import AnikotoIE, AnikotoTvIE

for _cls in (AnikotoIE, AnikotoTvIE):
    _cls.__module__ = 'yt_dlp_plugins.extractor.anikoto'
