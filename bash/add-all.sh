# Not sure why I was doing this initially instead of `git add -u`.
#  git ls-files --modified --others --exclude-standard -- '*.org' \
#      | xargs git add

for i in `cat list-of-repositories.txt`; do
  echo ""
  cd $i
  echo $i
  git add --all
  cd -
done
