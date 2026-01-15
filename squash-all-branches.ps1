$ErrorActionPreference = "Stop"

# Get all local branches
$branches = git for-each-ref --format="%(refname:short)" refs/heads/ | Where-Object { $_ -notin @("main", "develop") }


foreach ($branch in $branches) {

    Write-Host "Processing branch: $branch" -ForegroundColor Cyan

    # Checkout the branch
    git checkout $branch | Out-Null

    # Create orphan branch (no history)
    git checkout --orphan temp-orphan | Out-Null

    # Stage everything
    git add -A

    # Commit current state
    git commit -m "Latest state of $branch" | Out-Null

    # Delete original branch and rename orphan
    git branch -D $branch | Out-Null
    git branch -m $branch | Out-Null
}

Write-Host "All branches squashed to a single commit." -ForegroundColor Green
