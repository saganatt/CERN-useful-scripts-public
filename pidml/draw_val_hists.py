#! /usr/bin/env python3

import argparse

from ROOT import TCanvas, TFile, gROOT, gPad

histnames = ["hTPCSigvsPt", "hTOFBetavsPt", "hTRDSigvsPt"]
tasks = ["pid-ml-producer-mc"]

def main(file):
    gROOT.SetBatch(True)

    print(f"Processing file {file}")
    f = TFile(file)

    for task in tasks:
        c = TCanvas(task, task, 10, 10, 2*500, 3*400)
        c.Divide(1, 3)
        for ind, hn in enumerate(histnames):
            print(f"Drawing {task}/{hn}")
            hist = f.Get(f"{task}/{hn}")

            c.cd(ind + 1)

            gPad.SetLeftMargin(0.15)
            gPad.SetBottomMargin(0.15)
            gPad.SetRightMargin(0.15)
            gPad.SetLogz()

            hist.GetYaxis().SetTitleOffset(0.6);
            hist.GetYaxis().SetTitleSize(0.05);
            hist.GetYaxis().SetLabelSize(0.04);
            hist.GetXaxis().SetTitleSize(0.05);
            hist.GetXaxis().SetLabelSize(0.04);

            hist_drawn = hist.DrawClone("colz")
            gPad.Update()

            stats = hist_drawn.FindObject("stats")
            stats.SetX1NDC(0.70)
            stats.SetX2NDC(0.84)
            stats.SetY1NDC(0.88)
            stats.SetY2NDC(0.64)
        c.SaveAs(f"{task}.png")


if __name__ == "__main__":
    pass
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("file", type=str, help="Input file")
    args = parser.parse_args()
    main(file=args.file)

