---
version: 1
slug: "dsa-widget-dsa-ini"
primary_target: "dsa_widget/Dsa.ini"
related_targets: ["dsa_widget/@Resources/Dsa.lua"]
---

# DSA widget

Scope: the Rainmeter DSA tracker (dsa_widget/Dsa.ini). Mode: Operate (glanceable status surface).
Audience and job: the owner glances at the desktop to see how many DSA problems they solved each day this month, and whether today is done.
Data: dsa_widget/solved.txt, written by Claude on request. Tracking began 2026-12-01.
Must keep: one square per day, one shade only, every past/today square shows its count (0 included), future days blank, month total.
Bar: GitHub's contribution graph, played straight (user took the category standard twice, 2026-12-01, including over a bolder re-roll).
Position: mirrors the United ticket. Rainmeter.ini [Dsa] WindowX=45R, AnchorX=0R, WindowY=30, so the card's right edge sits 45px from the screen edge, as the ticket's left edge does.

## Direction contract

THESIS: The month as a GitHub contribution graph: the familiar grid, executed with GitHub's own precision. It refuses novelty skins on a pattern the owner already reads fluently.

OWN-WORLD: the United ticket's exact colours (user call, 2026-12-24, after trying GitHub dark and a softer lookalike palette). Canvas pure white 255,255,255 (user call; the ticket was made white to match), border 0,0,0,40, empty cell 238,238,235 with a near-invisible 1px edge, United red 218,41,28 for solved with white count and date, as on the matchday stub. Text fg 20,20,20, muted 105,105,105, future dates 150,150,146. Hovering a day shows GitHub's tooltip wording. Segoe UI (the platform face, as GitHub uses system-ui). Card radius 6.

STORY: Glance: total this month, which days are filled, today's count. Done.

FIRST VIEWPORT: Card 344 wide (the United ticket's width), top-right. Header: "DSA" bold, month + year muted, total right as "N solved". Weekday header Mon-Sun. Calendar grid: days across, weeks down, 40px cells, 6px gutters, radius 5; date small top-left, count large centred (white on red, muted on empty); future cells faint with date only. Today: 2px fg outline. Footer: current streak left, month best right, numbers dark. Hover: GitHub tooltip wording.

FORM: Canon (standing exit), GitHub contribution graph. seed:5f70c625d4907293

FINISH: unreviewed and undocumented is unfinished; this build ends with the finish review, the verdict, DESIGN.md, and every shipping raster carrying its provenance
