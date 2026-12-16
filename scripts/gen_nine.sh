src_dir=$PWD
out_dir=$PWD/out
upd_dir=$PWD/updates

mkdir -p $out_dir/src
mkdir -p $out_dir/work

echo Downloading .json files from SourceForge
scp -i ~/.ssh/id_rsa\
  jengelsk@frs.sourceforge.net:/home/pfs/project/bananaos/Samsung/9.x/json/*.json $upd_dir

#echo Downloading latest.txt from SourceForge
#scp -i ~/.ssh/id_rsa\
#  jengelsk@frs.sourceforge.net:/home/pfs/project/bananaos/Samsung/9.x/latest.txt $out_dir/


#timestamp=$(<./out/latest.txt)

#rel_info=$(grep -m 1 "version" $out_dir/src/m51-inc-$timestamp.json)
#val_base=$(grep -m 1 "incremental" $out_dir/src/m51-inc-$timestamp.json)
#prev_version=${val_base: -10:10}



#echo "- Creating release_info.txt"
#cp $upd_dir/rel_info.txt $upd_dir/"${rel_info: -15:15}".txt

echo "- Pushing changes"
git add updates/
git add scripts/
git commit -m "update OTA config files"
git push -f origin nine
