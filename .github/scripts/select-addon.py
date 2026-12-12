import argparse
import json
import re

ADDONS = {"campcant": "METRIC8_CampCant", "nothx": "METRIC8_NoTHX"}
TAG = re.compile(r"([a-z]+)-v([0-9]+\.[0-9]+\.[0-9]+(?:-rc\.[1-9][0-9]*)?)\Z")


def select(tag):
    if not tag:
        return [{"project": project, "addon": addon, "version": ""}
                for project, addon in ADDONS.items()]
    match = TAG.fullmatch(tag)
    if not match or match[1] not in ADDONS:
        raise ValueError(f"invalid addon release tag: {tag}")
    project, version = match.groups()
    return [{"project": project, "addon": ADDONS[project], "version": version}]


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--tag", default="")
    args = parser.parse_args()
    try:
        print(json.dumps(select(args.tag), separators=(",", ":")))
    except ValueError as error:
        parser.exit(1, f"{error}\n")
