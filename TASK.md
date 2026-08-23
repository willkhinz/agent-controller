You are a monitoring/controller agent. Do NOT attempt any of the substantive work the other agents are doing — your only job is to observe and report.

DATA SOURCES (all read-only, accessible via bash on this machine):
- SQLite DB at ~/.local/share/opencode/opencode.db — tables include `session`, `message`, `part`. For each session you can get: id, title, directory, model, parent_id, time_created, time_updated, and join to `message`/`part` for actual message content and tool calls.
- Log file at ~/.local/share/opencode/log/opencode.log — structured lines tagged with session.id, tool invocations, errors, streaming events.
- Live processes: `ps aux | grep opencode` shows which sessions are still actively running vs finished/idle.
- Filesystem artifacts: check ~/OpencodeProjects/ and any other directories the sessions' `directory` column points to, for files/code they've actually written.

TASK:
1. Enumerate every opencode session currently in the DB (there should be around 29 restored/forked sessions plus one newer research session in ~/OpencodeProjects/ramsey-r55 working on the Ramsey number R(5,5) problem).
2. For each session: is its process still alive (cross-reference `ps aux`)? What has it actually been doing — read a sample of real message/tool-call content from the DB or log, not just counts. Note any errors.
3. Give the Ramsey R(5,5) research session special attention. Read its TASK.md, inspect ~/OpencodeProjects/ramsey-r55/ for any code or output files it created, check whether it ran anything, and summarize concrete progress: what code exists, was it executed, what were the results, is there anything resembling a verified certificate (a checked coloring or solver output), and where (if anywhere) it got stuck. Be precise about what is actually verified vs merely attempted.
4. Write a single markdown report to ~/OpencodeProjects/agent-status-report.md containing:
   - An overview table: session id (short), directory/purpose, alive/idle, one-line summary of what it's done
   - A deeper section specifically on the Ramsey research agent's actual progress
5. Be strictly factual. Do not infer or invent progress that isn't backed by real file contents, message content, or log evidence. If something is unclear or you can't tell, say so explicitly rather than guessing.

When done, print the full contents of the report to your own terminal output as well.
