set -e
set -v

# merge master into develop
git checkout main
git checkout develop
git merge main -m "chore(release): Merge main into develop"

# push everything
git push gitlab develop:develop  -o ci.skip
