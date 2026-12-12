// Spelling correction for search (M9): each word of the query that isn't in
// our own vocabulary (words from topic names, bundle and card titles) is
// swapped for the closest vocabulary word, if one is close enough. So
// "vulcanos" searches as "volcanoes". Short words are left alone.

export function vocabulary(texts: string[]): Map<string, number> {
  const counts = new Map<string, number>();
  for (const t of texts) {
    for (const w of t.toLowerCase().match(/\p{L}{3,}/gu) ?? []) counts.set(w, (counts.get(w) ?? 0) + 1);
  }
  return counts;
}

// Optimal string alignment distance (Levenshtein plus swapped neighbours).
function distance(a: string, b: string, max: number): number {
  if (Math.abs(a.length - b.length) > max) return max + 1;
  const d: number[][] = Array.from({ length: a.length + 1 }, (_, i) => [i, ...Array(b.length).fill(0)]);
  for (let j = 1; j <= b.length; j++) d[0][j] = j;
  for (let i = 1; i <= a.length; i++) {
    let rowMin = Infinity;
    for (let j = 1; j <= b.length; j++) {
      const cost = a[i - 1] === b[j - 1] ? 0 : 1;
      d[i][j] = Math.min(d[i - 1][j] + 1, d[i][j - 1] + 1, d[i - 1][j - 1] + cost);
      if (i > 1 && j > 1 && a[i - 1] === b[j - 2] && a[i - 2] === b[j - 1]) d[i][j] = Math.min(d[i][j], d[i - 2][j - 2] + 1);
      rowMin = Math.min(rowMin, d[i][j]);
    }
    if (rowMin > max) return max + 1;
  }
  return d[a.length][b.length];
}

/** The query with misspelt words corrected, or null when nothing changed. */
export function correct(query: string, vocab: Map<string, number>): string | null {
  let changed = false;
  const out = query.replace(/\p{L}+/gu, (word) => {
    const w = word.toLowerCase();
    if (w.length < 5 || vocab.has(w)) return word;
    const max = w.length <= 7 ? 1 : 2;
    let best: string | null = null, bestD = max + 1, bestCount = 0;
    for (const [v, count] of vocab) {
      const dist = distance(w, v, max);
      if (dist < bestD || (dist === bestD && count > bestCount)) {
        best = v; bestD = dist; bestCount = count;
      }
    }
    if (best === null || bestD > max) return word;
    changed = true;
    return best;
  });
  return changed ? out : null;
}
