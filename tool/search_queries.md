# Search test queries (M9.5)

Run through the `embed-topics` probe mode (service key, 6 queries per call):
`{"probe": ["monsoon", "budhism", …]}`. Re-run when subjects are added and
re-tune `STRONG` / `WEAK` in `supabase/functions/search-topics/index.ts`.

Thresholds set 14 Nov 2026: match ≥ 0.70, closest ≥ 0.60, else nothing yet.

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

Known weak spot: the closest/nothing line at 0.60 has a margin of about 0.01
(stoicism 0.591, solar eclipse 0.608). gte-small packs meanings into a narrow
band; a stronger model would widen it.
