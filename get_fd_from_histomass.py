"""
Open root file and extract the fd cut part from histomass name
"""

import argparse

from ROOT import TFile, gROOT # pylint: disable=import-error

def main():
    """
    Main
    """
    gROOT.SetBatch(True)

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("infile", type=str, help="Input file")
    args = parser.parse_args()

    with TFile(args.infile) as fin:
        for key in fin.GetListOfKeys():
            histname = key.GetName()
            print(histname[-4:])
            break

if __name__ == "__main__":
    main()
