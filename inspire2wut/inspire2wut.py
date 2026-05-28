#!/usr/bin/python3

# A script to convert .bib file from InspireHEP to the spreadsheet
# of scientific achievements from WUT / Polon.

# TODO: Lacking elements, for manual completion:
# - number of all authors (neither in Inspire bib, nor on arXiv)
# - names and ORCIDs of all authors (unreal with ALICE!)
# - whether the article was published in conference proceedings + details
# - journal ISSN

# TODO: Always re-check open access details:
# - was it published *after* the journal publication?
#   If yes, how many months later?
#   The assumption is that ALICE releases papers first to arXiv, then to journals
# - is there another license?
# - what version of the manuscript is on arXiv?

# InspireHEP example:
# @article{Graczykowski:2022zae,
#     author = "Graczykowski, \L{}ukasz Kamil and Jakubowska, Monika and Deja, Kamil Rafa\l{} and Kabus, Maja",
#     collaboration = "ALICE",
#     title = "{Using machine learning for particle identification in ALICE}",
#     eprint = "2204.06900",
#     archivePrefix = "arXiv",
#     primaryClass = "nucl-ex",
#     doi = "10.1088/1748-0221/17/07/C07016",
#     journal = "JINST",
#     volume = "17",
#     number = "07",
#     pages = "C07016",
#     year = "2022"
# }

# Spreadsheet:
# DOI | article title | scientific discipline | institution (WUT) | number of all authors |
# other authors names and ORCIDs | review article? | conference name, date, place |
# journal and ISSN | publication year | volume | pages |
# open access method | open access version | license | open access date |
# open access before / together / after publication? | months from publication till open access

import sys
import bibtexparser as bp
import arxiv
import csv

with open(sys.argv[1]) as bibtex_file, open(sys.argv[2], 'w', newline='') as ofile:
    bd = bp.load(bibtex_file)
    cwriter = csv.writer(ofile, delimiter=',')
    for art in bd.entries_dict:
        ae = bd.entries_dict[art]
        if 'journal' in ae:
            oa_version = "ostateczna wersja autorska zaakceptowana do publikacji"
            doi = ''
            if 'doi' in ae:
                doi = ae['doi']

            search = arxiv.Search(id_list=[ae['eprint']])
            paper = next(search.results())
            pdate = "%s/%s/%s" % (paper.published.day, paper.published.month, paper.published.year)

            cwriter.writerow([doi, paper.title, "nauki fizyczne", "Politechnika Warszawska", "", "",
                              "nie", "nie", ae['journal'], ae['year'], ae['volume'], ae['pages'],
                              "otwarte repozytorium (arXiv)", oa_version,
                              "arXiv.org perpetual, non-exclusive license", pdate,
                              "przed", "-"])
