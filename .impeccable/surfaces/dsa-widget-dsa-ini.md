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
Bar: GitHub's contribution graph, played straight (user took the category standard).

## Direction contract

THESIS: The month as a GitHub contribution graph: the familiar grid, executed with GitHub's own precision. It refuses novelty skins on a pattern the owner already reads fluently.

OWN-WORLD: GitHub dark: canvas 13,17,23, border 48,54,61, empty cell 22,27,34 with a 1px border, one green 57,211,83 for solved. Text fg 230,237,243, muted 125,133,144. Segoe UI (the platform face, as GitHub uses system-ui). Small rounded squares (radius 3), 3px gutters.

STORY: Glance: total this month, which days have green, today's count. Done.

FIRST VIEWPORT: Slab ~220 wide. Header row: "DSA" bold left, month muted beside it, total right-aligned as "N solved". Grid below: weekday labels Mon/Wed/Fri left like GitHub; columns are weeks, rows Mon-Sun; each cell shows its count centred (dark ink on green, muted on empty); future cells are empty with no number at reduced opacity. Signature move: today's cell carries a 1px fg-coloured outline, GitHub's focus treatment.

FORM: Canon (standing exit), GitHub contribution graph. seed:5f70c625d4907293

FINISH: unreviewed and undocumented is unfinished; this build ends with the finish review, the verdict, DESIGN.md, and every shipping raster carrying its provenance
