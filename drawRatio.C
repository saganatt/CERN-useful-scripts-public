Float_t gpTMin = 0.51;
Float_t gpTMax = 49.99;
Float_t gZVtxRange = -1;

void SetupRanges(CorrelationContainer *obj) {
  obj->setEtaRange(0, 0);
  obj->setPtRange(gpTMin, gpTMax);
  if (gZVtxRange > 0)
    obj->setZVtxRange(-gZVtxRange + 0.01, gZVtxRange - 0.01);
}

void GetSumOfRatios(CorrelationContainer *h, CorrelationContainer *hMixed,
                    TH1 **hist, CorrelationContainer::CFStep step,
                    Float_t centralityBegin, Float_t centralityEnd,
                    Float_t ptBegin, Float_t ptEnd,
                    Bool_t normalizePerTrigger = kTRUE) {
  Printf("GetSumOfRatios | step %d | %.1f-%.1f%% | %.1f - %.1f GeV/c | %.1f - "
         "%.1f GeV/c",
         step, centralityBegin, centralityEnd, gpTMin, gpTMax, ptBegin, ptEnd);

  h->setCentralityRange(centralityBegin, centralityEnd);
  hMixed->setCentralityRange(centralityBegin, centralityEnd);
  *hist = h->getSumOfRatios(hMixed, step, ptBegin, ptEnd, normalizePerTrigger);

  TString str;
  str.Form("%.1f < p_{T,trig} < %.1f", ptBegin - 0.01, ptEnd + 0.01);

  TString str2;
  str2.Form("%.2f < p_{T,assoc} < %.2f", gpTMin - 0.01, gpTMax + 0.01);

  TString newTitle;
  newTitle.Form("%s - %s - %.0f-%.0f", str.Data(), str2.Data(), centralityBegin,
                centralityEnd);
  if ((*hist))
    (*hist)->SetTitle(newTitle);
}

void drawRatio(const char *fileNamePbPb1 = "oldMixingGRID_AnalysisResults.root",
               const char *fileNamePbPb2 = "newMixingGRID_AnalysisResults.root",
               const char *outputFile = "dphi_corr_GRID.root",
               const char *folder = "correlation-task") {
  gStyle->SetOptStat(1111111);

  CorrelationContainer::CFStep step =
      CorrelationContainer::kCFStepReconstructed;
  Bool_t normalizePerTrigger =
      kTRUE; // don't do this if histograms are to be merged with other periods
             // later -> Use MergeDPhiFiles below

  auto file = TFile::Open(outputFile, "RECREATE");
  file->Close();

  Int_t maxLeadingPt = 2;
  Float_t leadingPtArr[] = {1.0, 2.0, 3.0};

  Int_t maxAssocPt = 2;
  Float_t assocPtArr[] = {1.0, 2.0, 3.0};

  Int_t maxCentrality = 4;
  Float_t centralityArr[] = {0, 10, 20, 40, 80};

  auto inputFile1 = TFile::Open(fileNamePbPb1);
  auto inputFile2 = TFile::Open(fileNamePbPb2);
  auto hMixed1 =
      (CorrelationContainer *)inputFile1->Get(Form("%s/mixedEvent", folder));
  auto hMixed2 =
      (CorrelationContainer *)inputFile2->Get(Form("%s/mixedEvent", folder));

  auto eventHist = hMixed1->getEventCount();
  Printf("Events with centrality: %d",
         (int)eventHist->Integral(eventHist->GetXaxis()->FindBin(6.),
                                  eventHist->GetXaxis()->FindBin(6.),
                                  eventHist->GetYaxis()->FindBin(0.),
                                  eventHist->GetYaxis()->FindBin(99.9)));
  Printf("Events: %d", (int)eventHist->ProjectionX()->Integral(
                           eventHist->GetXaxis()->FindBin(6.),
                           eventHist->GetXaxis()->FindBin(6.)));

  TH2 *mixedTwoD1 = (TH2 *)hMixed1->getPerTriggerYield(step, 2.01, 3.99);
  TH2 *mixedTwoD2 = (TH2 *)hMixed2->getPerTriggerYield(step, 2.01, 3.99);
  auto ratio = (TH2 *)mixedTwoD1->Clone("ratio");
  ratio->Divide(mixedTwoD2);

  for (int i = 0; i < ratio->GetNbinsX(); i++) {
    for (int j = 0; j < ratio->GetNbinsY(); j++) {
      Double_t binContent = ratio->GetBinContent(i, j);
      Double_t mixedBin1 = mixedTwoD1->GetBinContent(i, j);
      Double_t mixedBin2 = mixedTwoD2->GetBinContent(i, j);
      if (binContent != 1.0 && binContent != 0.0) {
        Printf("Bin: %d, %d contains: %f, old mixing: %f, new mixing: %f", i, j,
               binContent, mixedBin1, mixedBin2);
      }
    }
  }

  new TCanvas;
  ratio->Draw("SURF1");

  delete hMixed1;
  delete hMixed2;
}

