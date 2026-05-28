# Inspire2WUT

Scripts to extract information for the WUT Doctoral Students publication report.

**NOTE:** This is adjusted for HEP students with some assumptions. Use with caution!

## Instructions

1. Go to InspireHEP page with your authorship, e.g.: https://inspirehep.net/authors/1909729.<br>
   I assume that Inspire has the most complete list of your publications.

2. Download a `*.bib` file with your publications by clicking on `cite all` and `BibTeX`.<br>
   Move the file to your directory with scripts.

3. Run: `./inspire2wut.py INSPIRE-CiteAll.bib lista.csv` to get a CSV with your articles.

4. Open the spreadsheet in an editor of your choice and import the csv to the publications table.<br>
   **NOTE:** Web Excel sucks and does not have such functionality. Better to use Google Sheets or Libre Office.

5. Check carefully that the data is correct! In particular: 
    1. Lacking elements, for manual completion:
        - number of all authors (neither in Inspire bib, nor on arXiv)
        - names and ORCIDs of all authors (unreal with ALICE!)
        - whether the article was published in conference proceedings + details
        - journal ISSN

    2. Always re-check open access details -- I think that in ALICE they always follow the defaults but I am not sure...
        - was it published *after* the journal publication?
        - if yes, how many months later?<br>
          The default assumption is that ALICE releases papers first to arXiv, then to journals
        - is there another license on arXiv?
        - what version of the manuscript is on arXiv?

## Get the authors list and count the authors

This needs to be partially manual, as the complete authors lists are only on journal websites / pdfs.

Copy a list of authors from a website into a `*.txt` file, e.g., `authors.txt`.

Run:
```
./count-authors.sh authors.txt
```

It will output the number of all authors, and by the way it will clear the `authors.txt` of superscript adnotations. You can then copy the content of the file in the authors field of the spreadsheet.

I also used `wut_authors.txt` list, which contains all WUT ALICE authors with their ORCID. My co-authors cell (column G in the spreadsheet) looks like this:

```
PW:
<list from wut_authors.txt, excluding me>

Wszyscy:
<list from authors.txt>

```

**Tip:** Use Ctrl+Enter to write a newline in a spreadsheet cell.
