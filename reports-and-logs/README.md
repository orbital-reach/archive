# Reports and Logs

The project's own records, of the project as a whole rather than of one
part of the exhibit: the team's final report, the log of every part
bought, and a record of the project's use of AI.

| File | What it is |
|---|---|
| [final-report.pdf](final-report.pdf) | The team's final report for the course ME 4182, 139 pages, kept as it was received (2026-12-11): the customer's needs, the concepts and how one was chosen, the design of the control panel, desk, enclosure and tools, the analysis and the prototypes, the control panel tried by Nickajack students, and the exhibit as installed. Its appendices: the morph chart, pictures of the station's screens, concept sketches, the budget and parts list, and the FMEA |
| [purchase-log.xlsx](purchase-log.xlsx) | The project's purchase log (below) |
| [ai-usage-record.md](ai-usage-record.md) | A record of the project's use of AI, day by day, from the git history. Drafted 2026-12-09 |

The team's ideas for future projects and for lessons are in
[future-ideas](../future-ideas/).

## Purchase Log

[purchase-log.xlsx](purchase-log.xlsx) (received
2026-12-11 as `bom.xlsx`) holds every part bought from 2026-09-15 to
2026-12-07, for the whole exhibit, with the date it was asked for and
last updated, how many, its link, its cost and the running total. Three
things were taken out before it was added here: the column saying who
bought each part, the column saying whether each had arrived, and one
link to an order's invoice (row 131, 175 M5 screws). Its layout was then
made easier to read: column widths, dates as 2026-10-02, costs in
dollars, each link shown by its shop's name, the header row frozen, with
filters. The 31 rows typed in from receipts, all bought at Home Depot,
say `Home Depot (receipt)` where the others have a link.

A column was added, **Shop's Part Number**: the shop's own number for
the part. For 124 of the 130 rows with a link it is taken from the link
(Amazon's ASIN, Home Depot's item number, and Adafruit's, eBay's, Ace
Hardware's and Target's). The 31 receipt rows, and the corner braces,
whose link is a Home Depot search, have the Home Depot number of a
product near in name and price, found on Home Depot's site (search
results, 2026-12-11), not read from a receipt or an order: `likely`
where the listed price was the price paid, `closest` where it was only
near, and for a few rows far from it. Each of those cells has a comment
naming the product and its listed price. The other 6 rows say
`unknown`: the arm and its two grippers from Elephant Robotics, the
shielding from Aircraft Spruce, the lidar from RobotShop, and the M5
screws whose invoice link was taken out. The other values are as
received; only the running total is rounded to the cent.

**Three rows were added on 2026-12-13**, at the end: an H-bridge motor
driver ($6.49), an STM32 microcontroller board ($37.21) and an enclosure
fan ($9.99), one of each, from Amazon. They come from the team's own copy
of the log (`2026-12-11-bom (3).xlsx`, saved 2026-12-11 at 22:14, in its
*Draft Submission Documentation*), which has no dates, so their date cells
are empty. Their part numbers are the Amazon numbers (ASINs) in that
copy's links, where its own column gives `L289N`, `Nudelo-L479RG` and
`SCCCF: 744933534620`; their links are cut to the product page. An
earlier print of that copy (`III.a.v.pdf`, 18:12 the same day) gives the
STM32 board a quantity of 5; the copy itself, and the final report's
Appendix D, give 1, which is used here. The running total now ends at
$4,590.41. The team's copy is not kept: its running total counts one of
the two cameras on row 5 and the other on row 14, and adds $21.21 for
each of the three new rows whatever its cost, to end at $4,600.35.

The control panel's own parts list, with the shops its builders chose, is
in the panel's build files, in
[control-panel](../control-station/control-panel/).
