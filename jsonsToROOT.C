// A macro to convert JSON files to separate ROOT files with TStrings

#include "TBuffer.h"
#include "TFile.h"
#include "TString.h"

#include <fstream>
#include <iostream>
#include <string>

TString readAsString(std::string &filename) {
  std::ifstream is;
  is.open(filename);
  if (!is.good()) {
    throw std::runtime_error("Unable to open file: " + filename);
  }
  std::stringstream tmp;
  tmp << is.rdbuf();
  is.close();
  TString fileString(tmp.str().c_str());
  return fileString;
}

TString readAsByte(std::string &filename) {
  std::ifstream is(filename, std::ifstream::binary);
  if (!is.good()) {
    throw std::runtime_error("Unable to open file: " + filename);
  }
  is.seekg(0, is.end);
  int length = is.tellg();
  is.seekg(0, is.beg);
  char *buffer = new char[length];
  is.read(buffer, length);
  if (!is.good())
    std::cout << "Only " << is.gcount() << " characters could be read"
              << std::endl;
  is.close();
  TString fileString(buffer);
  return fileString;
}

void jsonsToROOT() {
  std::vector<std::string> input_files{
      "All/simple_model_211.json", "All/columns_for_training.json",
      "train_208_mc_with_beta_and_sigmas_scaling_params.json"};
  std::vector<std::string> root_files{
      "All/simple_model_211_json.root", "All/columns_for_training.root",
      "train_208_mc_with_beta_and_sigmas_scaling_params.root"};

  for (int i = 0; i < input_files.size(); i++) {
    std::unique_ptr<TFile> rootFile(
        TFile::Open(root_files[i].c_str(), "RECREATE"));
    TString fileString = readAsString(input_files[i]);
    // TString fileString = readAsBytes(input_files[i]);
    rootFile->WriteObject(&fileString, "temp");
  }
}
