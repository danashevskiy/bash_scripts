if [ "$1" == "-h" ]; then
  echo "Usage: `basename $0` [path to the file to analyze]"
  exit 0
fi


echo 'file output' > ./log_file
file $1 >> ./log_file
echo >> ./log_file
echo 'ls output' >> ./log_file 
ls -l $1 >> ./log_file
echo >> ./log_file
echo 'string output see in strings_output' >> ./log_file
strings $1 >> ./strings_output
echo >> ./log_file
echo 'readelf: Shared libs' >> ./log_file
readelf -d $1 >> ./log_file
echo >> ./log_file
