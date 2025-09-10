for i in `cat list-of-repositories.txt`; do
  cd $i
  echo "" && echo "===============" && echo "REPO: " $i
  git log --name-status
  cd -
done
