param([string]$Dir, [string]$Tool = '', [int]$Count = 5)

# Pastel tab colors; each tab gets a different one (max 12 tabs).
$palette = '#eb827b', '#df9047', '#bca434', '#84b65e', '#34be96',
           '#00bbcb', '#4daeee', '#909cf5', '#c18bde', '#e081b1'
$colors = @(Get-Random -Count $Count -InputObject $palette)

# Worktrees directly under .claude\worktrees, newest commit first.
$newest = git -C $Dir worktree list --porcelain |
    Where-Object { $_ -match '[\\/]\.claude[\\/]worktrees[\\/][^\\/]+$' } |
    ForEach-Object { $_.Substring(9) } |
    ForEach-Object { [pscustomobject]@{ Path = $_; Time = [int64](git -C $_ log -1 --format=%ct) } } |
    Sort-Object Time -Descending |
    Select-Object -First $Count

$wtArgs = @('-w', 'new')
for ($i = 0; $i -lt $newest.Count; $i++) {
    if ($i -gt 0) { $wtArgs += ';' }
    $wtArgs += @('new-tab', '--startingDirectory', $newest[$i].Path, '--tabColor', $colors[$i])
    if ($Tool -eq 'claude') { $wtArgs += @('cmd', '/k', 'claude', '--continue') }
    if ($Tool -eq 'codex')  { $wtArgs += @('cmd', '/k', 'codex', 'resume', '--last') }
}
wt @wtArgs