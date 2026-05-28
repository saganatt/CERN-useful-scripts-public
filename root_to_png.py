#!/usr/bin/env python
"""
file: root_to_png.py
brief: Dump all histograms from a ROOT file into png files
usage: ./root_to_png.py AnalysisResults.root my-out-dir/
author: Maja Kabus <mkabus@cern.ch>, CERN / Warsaw University of Technology
"""

import argparse

from ROOT import (  # pylint: disable=import-error,no-name-in-module
    TCanvas,
    TFile,
    gROOT,
)

def extract(directory):
    def accept_obj(entry):
        return "TH1" in entry.ClassName() or "TH2" in entry.ClassName() or "TH3" in entry.ClassName()

    list_names = []
    print(f"Directory {directory.GetName()}")
    for key in directory.GetListOfKeys():
        obj = directory.Get(key.GetName())
        print(f"obj {obj}")
        if not accept_obj(obj):
            continue
        if "TDirectory" in obj.ClassName():
            for key_sub in obj.GetListOfKeys():
                if not accept_obj(obj.Get(key_sub.GetName())):
                    continue
                list_names.append(f"{directory.GetName()}/{key.GetName()}/{key_sub.GetName()}")
            continue
        list_names.append(f"{directory.GetName()}/{key.GetName()}")
    return list_names

def main():
    """
    Main function.
    """
    gROOT.SetBatch(True)

    parser = argparse.ArgumentParser(description="Arguments to pass")
    parser.add_argument("input_file", help="input AnalysisResults.root file")
    parser.add_argument("outdir", help="output directory")
    args = parser.parse_args()

    with TFile(args.input_file) as infile:
        for key in infile.GetListOfKeys():
            histnames = extract(infile.Get(key.GetName()))
            for histpath in histnames:
                hist = infile.Get(histpath)
                canv = TCanvas(f"c_{hist.GetName()}", hist.GetTitle())
                canv.SetCanvasSize(800, 600)
                canv.cd()
                hist.Draw()
                for binn in range(hist.GetNbinsX()):
                    print(f"bin {binn + 1} content {hist.GetBinContent(binn + 1)}")
                canv.SaveAs(f"{args.outdir}/{hist.GetName()}.png")


if __name__ == "__main__":
    main()
