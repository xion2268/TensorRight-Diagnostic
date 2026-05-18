from pathlib import Path
import csv
import re

ROOT = Path('/mnt/c/Users/danda/Desktop/UWM/2026_spring/COMPSCI 790/TensorRight_Project')
OUT = ROOT / 'experiments' / 'instrumented_formula_boundary_slice_pad'
ANALYSIS = ROOT / 'analysis_outputs'
ANALYSIS.mkdir(parents=True, exist_ok=True)

variants = [
    ('D0', 'Baseline'),
    ('D1', 'newMap(rcSize) + sz>=1'),
    ('D2', 'newMap(rcSize) + sz>=0'),
    ('D3', 'newMap(rcSize), no size lower bound'),
    ('H1', 'remove explicit rcHigh>=0'),
]

def read(path: Path) -> str:
    return path.read_text(errors='replace') if path.exists() else ''

def find_last_marker(log: str) -> str:
    markers = re.findall(r'^\[(TASK|STAGE)-(START|END|FAIL)\]:.*$', log, flags=re.M)
    lines = [line for line in log.splitlines() if line.startswith('[TASK-') or line.startswith('[STAGE-')]
    return lines[-1] if lines else ''

summary_rows = []
stage_rows = []
task_rows = []

stage_re = re.compile(r'^\[STAGE-(START|END|FAIL)\]: ([^,]+)(?:, elapsed=([0-9.eE+-]+)s)?', re.M)
task_re = re.compile(r'^\[TASK-(START|END|FAIL)\]: ndim=(.*?)(?:, elapsed=([0-9.eE+-]+)s)?(?:, error=(.*))?$', re.M)
success_re = re.compile(r'\[SUCCESS-Overall\]: \[([0-9.eE+-]+)s\]')
wall_re = re.compile(r'WALL_SECONDS=([0-9.]+)')
rss_re = re.compile(r'MAX_RSS_KB=([0-9.]+)')

for variant, description in variants:
    vdir = OUT / variant
    log = read(vdir / 'run.log')
    status = read(vdir / 'status.txt').strip()
    run_exit = read(vdir / 'run_exit_code.txt').strip()
    time_meta = read(vdir / 'time_meta.txt')
    wall = wall_re.search(time_meta)
    rss = rss_re.search(time_meta)
    success = success_re.search(log)

    stage_counts = {'START': 0, 'END': 0, 'FAIL': 0}
    for m in stage_re.finditer(log):
        kind, name, elapsed = m.groups()
        stage_counts[kind] += 1
        stage_rows.append({
            'variant': variant,
            'event': kind,
            'stage': name,
            'elapsed_sec': elapsed or '',
        })

    task_counts = {'START': 0, 'END': 0, 'FAIL': 0}
    for m in task_re.finditer(log):
        kind, ndim, elapsed, error = m.groups()
        task_counts[kind] += 1
        task_rows.append({
            'variant': variant,
            'event': kind,
            'ndim': ndim,
            'elapsed_sec': elapsed or '',
            'error': error or '',
        })

    summary_rows.append({
        'variant': variant,
        'description': description,
        'status': status,
        'run_exit_code': run_exit,
        'wall_seconds': wall.group(1) if wall else '',
        'max_rss_kb': rss.group(1) if rss else '',
        'success_overall_runtime_sec': success.group(1) if success else '',
        'task_start_count': task_counts['START'],
        'task_end_count': task_counts['END'],
        'task_fail_count': task_counts['FAIL'],
        'stage_start_count': stage_counts['START'],
        'stage_end_count': stage_counts['END'],
        'stage_fail_count': stage_counts['FAIL'],
        'last_timing_marker': find_last_marker(log),
    })

summary_csv = ANALYSIS / 'instrumented_formula_timing_summary.csv'
with summary_csv.open('w', newline='') as f:
    writer = csv.DictWriter(f, fieldnames=list(summary_rows[0].keys()))
    writer.writeheader()
    writer.writerows(summary_rows)

stage_csv = ANALYSIS / 'instrumented_formula_stage_events.csv'
with stage_csv.open('w', newline='') as f:
    writer = csv.DictWriter(f, fieldnames=['variant', 'event', 'stage', 'elapsed_sec'])
    writer.writeheader()
    writer.writerows(stage_rows)

task_csv = ANALYSIS / 'instrumented_formula_task_events.csv'
with task_csv.open('w', newline='') as f:
    writer = csv.DictWriter(f, fieldnames=['variant', 'event', 'ndim', 'elapsed_sec', 'error'])
    writer.writeheader()
    writer.writerows(task_rows)

md = ANALYSIS / 'instrumented_formula_timing_summary.md'
with md.open('w') as f:
    f.write('# Instrumented Formula-Boundary Timing Summary\n\n')
    f.write('| Variant | Meaning | Status | Wall (s) | Success runtime (s) | Last timing marker |\n')
    f.write('|---|---|---|---:|---:|---|\n')
    for r in summary_rows:
        f.write(f"| {r['variant']} | {r['description']} | {r['status']} | {r['wall_seconds']} | {r['success_overall_runtime_sec']} | `{r['last_timing_marker']}` |\n")
    f.write('\nFiles generated:\n')
    f.write('- `instrumented_formula_timing_summary.csv`\n')
    f.write('- `instrumented_formula_stage_events.csv`\n')
    f.write('- `instrumented_formula_task_events.csv`\n')

print(summary_csv)
print(stage_csv)
print(task_csv)
print(md)
