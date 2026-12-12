# Search test queries (M9.5)

Run through the `embed-topics` probe mode (service key, 6 queries per call):
`{"probe": ["monsoon", "budhism", …]}`. Re-run when subjects are added and
re-tune `STRONG` / `WEAK` in `supabase/functions/search-topics/index.ts`.

Since 14 Nov 2026 (later): one line only, **match ≥ 0.70**; everything else
shows the closeby topics (there is no "nothing" state any more). Misspelt words
are corrected against our own vocabulary when that finds a better topic
(vulcanos → volcanoes, mauryn empire → mauryan empire, himalya passes →
himalaya passes, budhism, monsoom). The table below is from before the
correction and the one-line change; "closest" and "nothing yet" now both show
as closeby topics.

| Query | Expected | Top result (14 Nov) | Score |
|---|---|---|---|
| monsoon | match | Monsoon Branches and Rainfall | 0.855 |
| budhism (typo) | match | Buddhism: The Buddha and His Teaching | 0.745 |
| monsoom (typo) | match | Monsoon Branches and Rainfall | 0.711 |
| volcanoes | match | Rocks and Volcanoes | 0.851 |
| gupta | match | Gupta Empire | 0.847 |
| indus valley | match | Indus Valley: Cities and Sites | 0.859 |
| soil erosion | match | Soil Erosion and Conservation | 0.879 |
| rainy season in india | closest | Monsoon Branches and Rainfall | 0.655 |
| ashoka | closest | The Mauryan Empire | 0.632 |
| mountain passes | closest | Himalayan Passes | 0.659 |
| himalya passes | closest | Himalayan Passes | 0.614 |
| climate change | closest | Cyclones and Climate Swings | 0.625 |
| roman empire | closest | Gupta Empire | 0.610 |
| solar eclipse | closest | Stars, Comets and the Moon | 0.608 |
| earthquakes | closest | Rocks and Volcanoes | 0.616 |
| how rivers form deltas | closest | Drainage Systems | 0.625 |
| ancient egypt | closest | Stone Age and Prehistoric India | 0.615 |
| stoicism | nothing yet | (Buddhism) | 0.591 |
| personal finance | nothing yet | (Population of India) | 0.583 |
| how to invest | nothing yet | (Indian Industries) | 0.588 |
| psychology of habits | nothing yet | (Population of India) | 0.590 |
| quantum physics | nothing yet | (The Universe and the Solar System) | 0.583 |
| american civil war | nothing yet | (Population of India) | 0.564 |
| learn guitar | nothing yet | (Indian Soils) | 0.570 |

The old weak spot (a 0.01 margin at the closest/nothing line) is gone with
that line. The match line has a margin of about 0.05: name or typo hits score
0.71+, the best meaning-only result 0.66 (mountain passes). A relative score
(top minus the mean over all topics) was tried and didn't separate better.
Typo correction uses the words of all live cards, not just titles (fixed 14 Nov): erthquakes → earthquakes, tsunamy → tsunami, cyclon → cyclone, mangroove → mangrove. A correction is kept only when it finds a better topic (rajastan desert stays as typed; its closeby results are already right).

## Psychology wave 1 (14 Nov 2026, after the keyword signal `m9_search_keyword`)

A topic whose summary (name, bundle and card titles) contains every query word
gets +0.06. That separated two near-ties.

| Query | Result | Top (score) | Next |
|---|---|---|---|
| working memory | match | How memory works (.801) | |
| cognitive biases | match | Thinking traps (.884) | |
| what are emotions | match | Emotions (.827) | |
| why do I forget things | closest | How memory works (.621) | Biases .605 |
| how to remember what I study | closest | How memory works (.634) | |
| how long to form a habit | closest | Habits (.668) | |
| break a bad habit | closest | Habits (.654) | |
| habit loop | closest | Habits (.665) | |
| anchoring | closest | Thinking traps (.654) | World Geography .592 (was a .594/.592 tie) |
| sunk cost fallacy | closest | Thinking traps (.618) | Habits .577 |
| how to control anger | closest | Emotions (.611) | Habits .593 |
| fight or flight | closest | Emotions (.662) | Cyclones .600 (was a .602/.600 tie) |

## Card-title signal (15 Nov, migration 20261115063613)

+0.10 × trigram similarity when the query matches a live card title at 0.5
or above. It fixes queries that name a single card, which the topic's
averaged meaning used to dilute.

| Query | Before | After | Next |
|---|---|---|---|
| why do we dream | closest: Motivation .689 (Sleep .685) | match: Sleep .785 | Motivation .689 |
| ashoka | closest: Mauryan .632 | match: Mauryan .792 | Mauryan Admin .669 |
| anchoring | closest: Thinking traps .654 | match: .754 | .592 |
| fight or flight | closest: Emotions .662 | match: .762 | .600 |
| climate change | closest: Cyclones .625 | match: .785 | Atmosphere .610 |
| solar eclipse | closest: Stars .608 | match: .729 | .589 |
| jet lag / invisible gorilla / multitasking | (new topics) | match .750 / .739 / .764 | |

Unchanged, as intended:
- roman empire: closest, Gupta .610
- deep work: closest, .654 ("Deep sleep" is only 0.36 similar)
- stoicism: closest, .600
- personal finance: closest, .587
- ancient egypt: closest, .620
- earthquakes: closest, .616

Name hits can now score above 1.0 (mauryan empire 1.031). Only the 0.70
line matters, so that's harmless.
