#!/usr/bin/env python3
"""Rank Vale rules by how many alerts they raise, from the fewest to the most.

Use it to plan how to adopt NordicVale on a documentation set, enabling one
rule at a time. It reads the JSON that Vale writes, and has no project data.

    vale --output=JSON --no-global --minAlertLevel=suggestion doc > vale.json
    scripts/vale-rank.py vale.json
    scripts/vale-rank.py vale.json --exclude 'release-notes-\\d' --by area --csv out.csv

Options:
  --exclude REGEX   ignore files whose path matches (for example frozen release notes)
  --by area         also count the alerts per top-level directory
  --samples N       show N example alerts for each rule
  --baseline FILE   a second Vale JSON, shown as a column for comparison
  --csv FILE        write the table as CSV
"""
import argparse
import collections
import csv
import json
import re
import sys

ORDER = {'error': 0, 'warning': 1, 'suggestion': 2}


def load(path, exclude):
    """Return alerts as a list of (rule, level, file, line, message)."""
    alerts = []
    with open(path, encoding='utf-8') as f:
        data = json.load(f)
    for file, items in data.items():
        file = file.lstrip('./')
        if exclude and exclude.search(file):
            continue
        for a in items:
            alerts.append((a['Check'], a['Severity'], file, a['Line'], a['Message']))
    return alerts


def area(file):
    parts = file.split('/')
    return '/'.join(parts[:2]) if len(parts) > 2 else parts[0]


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('json')
    ap.add_argument('--exclude')
    ap.add_argument('--by', choices=['area'])
    ap.add_argument('--samples', type=int, default=0)
    ap.add_argument('--baseline')
    ap.add_argument('--csv')
    args = ap.parse_args()
    exclude = re.compile(args.exclude) if args.exclude else None

    alerts = load(args.json, exclude)
    base = collections.Counter(a[0] for a in load(args.baseline, exclude)) if args.baseline else None
    count = collections.Counter(a[0] for a in alerts)
    files = collections.defaultdict(set)
    level = {}
    for rule, sev, file, _, _ in alerts:
        files[rule].add(file)
        level[rule] = sev
    rows = sorted(count, key=lambda r: (ORDER.get(level[r], 3), count[r], r))

    header = ['rule', 'level', 'alerts', 'files'] + (['baseline'] if base is not None else [])
    table = [header] + [[r, level[r], count[r], len(files[r])] + ([base[r]] if base is not None else [])
                        for r in rows]
    widths = [max(len(str(row[i])) for row in table) for i in range(len(header))]
    for row in table:
        print('  '.join(str(v).ljust(widths[i]) if i < 2 else str(v).rjust(widths[i])
                        for i, v in enumerate(row)))
    for lv in ORDER:
        print(f'TOTAL {lv}: {sum(count[r] for r in rows if level[r] == lv)}')

    if args.by == 'area':
        print()
        for r in rows:
            c = collections.Counter(area(a[2]) for a in alerts if a[0] == r)
            print(f'{r}: ' + ', '.join(f'{k} {v}' for k, v in c.most_common(5)))
    if args.samples:
        print()
        for r in rows:
            for a in [x for x in alerts if x[0] == r][:args.samples]:
                print(f'{r}  {a[2]}:{a[3]}  {a[4]}')
    if args.csv:
        with open(args.csv, 'w', newline='', encoding='utf-8') as f:
            csv.writer(f).writerows(table)


if __name__ == '__main__':
    sys.exit(main())
