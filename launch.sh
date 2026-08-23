#!/bin/bash
cd "$HOME/OpencodeProjects/agent-controller"
exec "$HOME/.opencode/bin/opencode" --prompt "$(cat "$HOME/OpencodeProjects/agent-controller/TASK.md")"
