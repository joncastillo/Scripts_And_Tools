\## What it is



`c.bat` opens Windows Terminal tabs in one new window. Each tab starts in one of your newest worktrees and resumes the last session there.



\- `c.bat` runs a helper script, `c.ps1`, which does the work. Keep both files in the same folder.

\- The newest worktrees are the ones with the most recent commits under `D:\\dev\\projects\\walled\_city\_sim\\.claude\\worktrees`.

\- Each tab gets a different muted color.



\## How to run



Open any cmd prompt and type:



| Command | What you get |

|---|---|

| `c` | 5 plain shells |

| `c claude` | 5 tabs, each running `claude --continue` |

| `c codex` | 5 tabs, each running `codex resume --last` |

| `c claude 3` | 3 tabs with Claude |

| `c codex 8` | 8 tabs with Codex |



The first argument is the tool (`claude` or `codex`). The second is how many tabs to open. The maximum is 10.



\## Things to know



\- If a worktree has no earlier session, its tab shows an error and stays open at a prompt.

\- Both `claude` and `codex` must be on your PATH.

\- To change the folder, edit the `DIR` line at the top of `c.bat`.

