void merge(const char *path, 
	   const char *pattern,
	   const char *outfile=0,
	   int fbeg=0,
	   int fcount=1000){
  //Macro to merge the output root files of a batch job
  //The first argument is the GRID path under which the output files reside
  //The second argument is the file pattern e.g. "Pt.ESD.root"
  //The third argument is the output filename

  //connect to the GRID
  TGrid::Connect("alien://");

  //Query the f.c. and extract a TGridResult
  TGridResult* result = gGrid->Query(path,pattern);
  cout << "Got GRID result " << result << endl;

  //Create the TFileMerger instant
  TFileMerger m;
  
  Int_t i = 0;
  Int_t ma = 0;
  //Loop over the TGridResult entries and add them to the TFileMerger
  while(result->GetKey(i,"turl")) {
    if ((i>=fbeg) && (i<(fbeg+fcount))) 
      {
	m.AddFile(result->GetKey(i,"turl"));
	ma++;
      }
    i++;
  }
  //Merge
  if(ma) {
    if (outfile) m.OutputFile(outfile);
    m.Merge();
  }
}
