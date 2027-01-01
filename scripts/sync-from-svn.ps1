$ErrorActionPreference = "Stop"

$svnUrl = "https://svn.code.sf.net/p/equalizerapo/code/"
$mirrorUrl = "https://github.com/mirror/equalizerapo.git"
$destRemote = if ($env:DEST_REMOTE) { $env:DEST_REMOTE } else { "origin" }

$gitSvn = Get-Command git-svn -ErrorAction SilentlyContinue
if ($gitSvn) {
    Write-Host "Using git-svn against $svnUrl"
    if (-not (Test-Path ".git\svn")) {
        git svn init $svnUrl
    }
    git svn fetch
    git svn rebase
} else {
    Write-Host "git-svn not found; falling back to reference mirror $mirrorUrl"
    $hasRef = git remote | Select-String -Pattern '^reference$' -Quiet
    if (-not $hasRef) {
        git remote add reference $mirrorUrl
    }
    git fetch reference --tags
    git merge reference/main --ff-only
}

git push $destRemote main --tags
Write-Host "Sync finished."
" instructions">
PowerShell sync script for SVN or fallback mirror.