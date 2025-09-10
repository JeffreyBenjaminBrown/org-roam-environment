for i in `cat list-of-repositories.txt`; do
  echo ""
  cd $i
  echo $i
  git commit -m "more"
  cd -
done
