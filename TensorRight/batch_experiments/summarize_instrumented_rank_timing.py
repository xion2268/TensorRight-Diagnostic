from pathlib import Path
import csv
import re

ROOT = Path('/mnt/c/Users/danda/Desktop/UWM/2026_spring/COMPSCI 790/TensorRight_Project')
OUT = ROOT / 'experiments' / 'instrumented_rank_tasks_dot_rule01'
ANALYSIS = ROOT / 'analysis_outputs'
ANALYSIS.mkdir(parents=True, exist_ok=True)

log_path = OUT / 'run.log'
log = log_path.read_text(errors='replace') if log_path.exists() else ''
status = (OUT / 'status.txt').read_text().strip() if (OUT / 'status.txt').exists() else ''
time_meta = (OUT / 'time_meta.txt').read_text(errors='replace') if (OUT / 'time_meta.txt').exists() else ''

bound_m = re.search(r'^\[BOUND-INFERENCE-END\]: elapsed=([0-9.eE+-]+)s$', log, flags=re.M)
wall_m = re.search(r'WALL_SECONDS=([0-9.]+)', time_meta)
rss_m = re.search(r'MAX_RSS_KB=([0-9.]+)', time_meta)

task_start_re = re.compile(r'^\[TASK-START\]: ndim=(.*)$', re.M)
task_end_re = re.compile(r'^\[TASK-END\]: ndim=(.*), elapsed=([0-9.eE+-]+)s$', re.M)
task_fail_re = re.compile(r'^\[TASK-FAIL\]: ndim=(.*), elapsed=([0-9.eE+-]+)s, error=(.*)$', re.M)
stage_re = re.compile(r'^\[STAGE-(START|END|FAIL)\]: ([^,]+)(?:, elapsed=([0-9.eE+-]+)s)?$', re.M)

# Build a chronological mapping from stages to the currently active task.
events = []
for m in task_start_re.finditer(log):
    events.append((m.start(), 'TASK_START', m.groups()))
for m in task_end_re.finditer(log):
    events.append((m.start(), 'TASK_END', m.groups()))
for m in task_fail_re.finditer(log):
    events.append((m.start(), 'TASK_FAIL', m.groups()))
for m in stage_re.finditer(log):
    events.append((m.start(), 'STAGE', m.groups()))
events.sort(key=lambda x: x[0])

current_task = ''
task_rows = []
stage_rows = []
for _, etype, groups in events:
    if etype == 'TASK_START':
        current_task = groups[0]
        task_rows.append({'event': 'START', 'ndim': current_task, 'elapsed_sec': '', 'error': ''})
    elif etype == 'TASK_END':
        ndim, elapsed = groups
        task_rows.append({'event': 'END', 'ndim': ndim, 'elapsed_sec': elapsed, 'error': ''})
        current_task = ''
    elif etype == 'TASK_FAIL':
        ndim, elapsed, error = groups
        task_rows.append({'event': 'FAIL', 'ndim': ndim, 'elapsed_sec': elapsed, 'error': error})
        current_task = ''
    else:
        kind, stage, elapsed = groups
        stage_rows.append({'ndim': current_task, 'event': kind, 'stage': stage, 'elapsed_sec': elapsed or ''})

summary_rows = [{
    'status': status,
    'wall_seconds': wall_m.group(1) if wall_m else '',
    'max_rss_kb': rss_m.group(1) if rss_m else '',
    'bound_inference_elapsed_sec': bound_m.group(1) if bound_m else '',
    'task_count_started': sum(1 for r in task_rows if r['event'] == 'START'),
    'task_count_ended': sum(1 for r in task_rows if r['event'] == 'END'),
    'task_count_failed': sum(1 for r in task_rows if r['event'] == 'FAIL'),
}]

summary_csv = ANALYSIS / 'instrumented_rank_timing_summary.csv'
with summary_csv.open('w', newline='') as f:
    writer = csv.DictWriter(f, fieldnames=list(summary_rows[0].keys()))
    writer.writeheader()
    writer.writerows(summary_rows)

task_csv = ANALYSIS / 'instrumented_rank_task_times.csv'
with task_csv.open('w', newline='') as f:
    writer = csv.DictWriter(f, fieldnames=['event', 'ndim', 'elapsed_sec', 'error'])
    writer.writeheader()
    writer.writerows(task_rows)

stage_csv = ANALYSIS / 'instrumented_rank_stage_times.csv'
with stage_csv.open('w', newline='') as f:
    writer = csv.DictWriter(f, fieldnames=['ndim', 'event', 'stage', 'elapsed_sec'])
    writer.writeheader()
    writer.writerows(stage_rows)

md = ANALYSIS / 'instrumented_rank_timing_summary.md'
with md.open('w') as f:
    f.write('# Instrumented Rank-Task Timing Summary: Dot rule01\n\n')
    f.write(f"- Status: `{status}`\n")
    f.write(f"- Wall seconds: `{summary_rows[0]['wall_seconds']}`\n")
    f.write(f"- Bound inference elapsed seconds: `{summary_rows[0]['bound_inference_elapsed_sec']}`\n\n")
    f.write('| Task event | ndim | Elapsed (s) |\n')
    f.write('|---|---|---:|\n')
    for r in task_rows:
        f.write(f"| {r['event']} | `{r['ndim']}` | {r['elapsed_sec']} |\n")
    f.write('\nFiles generated:\n')
    f.write('- `instrumented_rank_timing_summary.csv`\n')
    f.write('- `instrumented_rank_task_times.csv`\n')
    f.write('- `instrumented_rank_stage_times.csv`\n')

print(summary_csv)
print(task_csv)
print(stage_csv)
print(md)
