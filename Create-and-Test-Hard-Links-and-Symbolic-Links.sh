#1. Create link_project with the required directories
cd $HOME
mkdir link_project/{master,linux_team,security_team,archive_team}
ls link_project
cd link_project

#2. Create master/server_procedure.txt and add at least five lines
touch master/server_procedure.txt
vim master/server_procedure.txt 
cat master/server_procedure.txt

#3. Create a hard link, an absolute symbolic link, and a relative symbolic link
ln master/server_procedure.txt linux_team/server_procedure_hard.txt
ln -s ../master/server_procedure.txt security_team/server_procedure_relative.txt
ln -s $HOME/link_project/master/server_procedure.txt archive_team/server_procedure_absolute.txt
ls -l linux_team/ security_team/ archive_team/


#4. Display inode numbers, link counts, and symbolic-link targets
ls -la master/server_procedure.txt linux_team/server_procedure_hard.txt security_team/server_procedure_relative.txt 
stat master/server_procedure.txt
stat linux_team/server_procedure_hard.txt

	#Display the targets of both symbolic links
readlink security_team/server_procedure_relative.txt 
readlink archive_team/server_procedure_absolute.txt 

#5. Edit through the hard link and verify through the original
echo "Verify all running services." >> linux_team/server_procedure_hard.txt
cat master/server_procedure.txt

#6. Edit through the symbolic link and verify through the hard link
vi security_team/server_procedure_relative.txt 
cat linux_team/server_procedure_hard.txt


#7. Rename the original and test all links
mv master/server_procedure.txt master/server_procedure_old.txt
cat linux_team/server_procedure_hard.txt

cat security_team/server_procedure_relative.txt 
cat archive_team/server_procedure_absolute.txt 
	# Both symbolic links are broken because their stored target pathname no longer exists.

#8. Restore the original name, delete the original, and test all links again
mv master/server_procedure_old.txt master/server_procedure.txt 
cat security_team/server_procedure_relative.txt
cat archive_team/server_procedure_absolute.txt 

rm master/server_procedure.txt 
cat linux_team/server_procedure_hard.txt 
cat security_team/server_procedure_relative.txt
cat archive_team/server_procedure_absolute.txt 


#9. Recreate the original pathname and retest the symbolic links
ln linux_team/server_procedure_hard.txt master/server_procedure.txt
cat linux_team/server_procedure_hard.txt 
cat archive_team/server_procedure_absolute.txt 
ls -li master/server_procedure.txt linux_team/server_procedure_hard.txt 

#10. Remove one symbolic link, verify the target remains, then remove the hard link and inspect the remaining link count
rm archive_team/server_procedure_absolute.txt
cat master/server_procedure.txt
rm linux_team/server_procedure_hard.txt
stat master/server_procedure.txt
cat security_team/server_procedure_relative.txt
 





