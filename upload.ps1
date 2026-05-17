$git = "C:\Program Files\Git\cmd\git.exe"

& $git init
& $git config user.email "yuvicomp@mtcl.com"
& $git config user.name "Yuvicomp MTCL"
& $git add .
& $git commit -m "Upload protected files"
& $git branch -M main
# Check if remote origin already exists
$remotes = & $git remote
if ($remotes -notcontains "origin") {
    & $git remote add origin "https://github.com/yuvicomp/MTCL-COMPUTER-CENTRE.git"
} else {
    & $git remote set-url origin "https://github.com/yuvicomp/MTCL-COMPUTER-CENTRE.git"
}

Write-Host "Pushing files to GitHub. You might see a GitHub sign-in popup. Please log in..."
& $git push -u origin main -f
