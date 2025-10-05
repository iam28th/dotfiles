#!/usr/bin/python

"""
yt-dlp wrapper to get artist/album info from bandacmp page,
and download tracks into "Artist - Album (Year)" folder,
preserving some mp3 tags.
"""

import json
import logging
import subprocess as sp
import sys
from html.parser import HTMLParser
from urllib import request


class AlbumParser(HTMLParser):
    def __init__(self):
        super().__init__()
        self.artist = ""
        self.album_title = ""
        self.year = None  # year published

    def full_album_name(self):
        """Artist - Title (Year)"""
        return self.artist + " - " + self.album_title + r" (%s)/" % self.year

    def handle_data(self, data):
        data = data.strip()
        if data.startswith("{"):
            data = json.loads(data)
            self.artist = data["byArtist"]["name"]
            self.year = data["datePublished"].split()[2]
            self.album_title = data["albumRelease"][0]["name"]


GENRE = "Dungeon Synth"


logging.basicConfig(level=logging.INFO, format="%(message)s...")
LOGGER = logging.getLogger()


def download_album(link):
    LOGGER.info("Opening url: " + link)
    parser = AlbumParser()
    with request.urlopen(link) as req:
        LOGGER.info("Parsing html")
        parser.feed(req.read().decode("utf-8"))

    folder = parser.full_album_name()
    LOGGER.info("Creating folder " + folder)
    print(folder)
    sp.run(["mkdir", "-p", folder])

    LOGGER.info("Calling yt-dlp")
    sp.run(
        f"yt-dlp --format mp3-128 {link}",
        shell=True,
        cwd=folder,
    )

    LOGGER.info("Setting tags (id3)")
    sp.run(  # TODO: one command
        [
            "id3",
            "-2",
            "-a",
            parser.artist,
            "-l",
            parser.album_title,
            "-y",
            parser.year,
            "-g",
            GENRE,
            "*",
        ],
        cwd=folder,
    )
    sp.run(["id3", "-2", "-m", "%a - %t.mp3"], cwd=folder)


if __name__ == "__main__":
    for link in sys.argv[1:]:
        download_album(link)
