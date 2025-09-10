for f in $(cat list-of-repositories.txt); do
    cd $f
    git log | grep -e "^Author: Jeffrey"  | wc
    cd ..
done
