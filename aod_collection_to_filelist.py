import argparse
import re
from xml.dom import minidom

parser = argparse.ArgumentParser(description="Arguments to pass")
parser.add_argument("input_filelist", help="txt file with list of paths to aod_collection.xml")

args = parser.parse_args()
regex = re.compile(r"^(.*)/([0-9]*/AO2D.root)$")

with open(args.input_filelist, "r") as filelist:
    for line in filelist:
        col = line.rstrip('\n')
        dom = minidom.parse(col)
        elements = dom.getElementsByTagName("file")

        for element in elements:
            orig_url = element.attributes["turl"].value
            fixed_url = regex.sub(r"\1/AOD/\2", orig_url)
            print(fixed_url)
