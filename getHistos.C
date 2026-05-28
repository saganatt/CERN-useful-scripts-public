

void getHistos(const char* infile = "AnalysisResults_O2.root",
               const char* d0Folder = "hf-task-d0",
               const char* hfCorrFolder = "task-hf-correlations")
{
  gStyle->SetOptStat(1111111);
  auto inputFile = TFile::Open(infile);

  std::vector<std::string> histos{"hptcand", "hptprong0", "hptprong1"};

  TCanvas c;
  for (auto& hist : histos) {
    auto hOld = (TH1F*)inputFile->Get(Form("%s/%s", d0Folder, hist.c_str()));
    hOld->Draw();
    //c->Modified();
    //c->Update();
    c.Print(Form("d0_%s.png", hist.c_str()));

    auto hOldUnsel =
      (TH1F*)inputFile->Get(Form("%s/%s_unsel", d0Folder, hist.c_str()));
    hOldUnsel->Draw();
    c.Print(Form("d0_%s_unsel.png", hist.c_str()));

    auto hNew =
      (TH1F*)inputFile->Get(Form("%s/%s", hfCorrFolder, hist.c_str()));
    hNew->Draw();
    c.Print(Form("hfcorr_%s.png", hist.c_str()));

    auto hNewUnsel =
      (TH1F*)inputFile->Get(Form("%s/%s_unsel", hfCorrFolder, hist.c_str()));
    hNewUnsel->Draw();
    c.Print(Form("hfcorr_%s_unsel.png", hist.c_str()));
  }
}
