#Important Always bring the IS last and all the components first.
#Note everything on linux is a file.
#linux version
cat /etc/redhat-release
uname -r "show OS version info"

#clear terminal or clrt+l

#Linux users
login to root sudo su -
switch user
su -user e.g. su - wbmadm
sudo deluser username (delete user)
adduser student "add new user"
passwd student "change password"
sudo usermod -aG sudo student "give sudo privilages"

#show about the host and user info.
whoami "show the user"
hostname "show hostname"

#list files
ls or ll
-l long listing
-S size
************************************************************
Regular File	-	Anywhere	Stores standard data like text, scripts, images, and compiled programs.
Directory	d	Anywhere	Acts as a folder that maps filenames to inodes to organize other files.
Symbolic Link	l	Anywhere	Functions as a shortcut or pointer referencing another file or directory.
Character Device	c	/dev/	Interfaces with hardware that transfers data sequentially, byte by byte.
Block Device	b	/dev/	Interfaces with storage hardware that reads and writes data in fixed-size blocks.
Named Pipe (FIFO)	p	/tmp/, /var/	Enables one-way, first-in-first-out data transfer between two processes.
Socket File	s	/run/, /tmp/	Allows two-way (full-duplex) inter-process communication on the same host.
*************************************************************
ls -lrt | grep server.log
ls -lrt | grep 100100582803
ls fun*      //with wild cards
ls -lrt *.c //with wild cards
ls -lrt arra?.c // with single unknown char
ls file[!a-z].txt //char not in the set
ls file[^a-z].txt //char not in the set

#file permissions
u- user
g- group
o- others
chmod 777 filename
read -4
write -2
excute -1
none permissions -0

#>> operator is the append redirection operator
history >>history.txt

#navigate directories
cd - switches your current working directory back to the previous directory you were in and prints its path.
cd ~/ appends home directory
cd .. go one level down
#make directory
mkdir foldername
mkdir -p test/test1/test2
#creating files in linux
touch filename
touch report_{A,B,C}.txt //create multiple files 
bash script--- create a file with .sh ext and add commands/ bash code. To run ./filename.sh
#echo
echo "my first line" > test.txt( creates a file called "test.txt" with txt)
echo "this was test" >> test.txt "add text to the next line in the file"
echo -e "firstline\nsecondline " > echomulti.txt (multiple lines)
nohup - ignores HUP(hangup) signal

#copy or move
cp report_[A-C].txt backup/ //copy files with wild cards to backup folder
cp -r dir1  dir2
mv dir1 dir2

#view files large and small 
tail -f server.log
tail -100f msi.log

cat _full_.log | grep -i erro
more filename.ext and then /"search string"

# linux processess
ps -ef | grep jvm
ps -ef | grep java
ps -fu wb( list processes run on the server with specific user)
ps -fu tomcat( list processes run on the server with specific user)
top list all the processes on the server (more to less)
kill -9 PID
kill -15 PID
#systemctl
sudo systemctl status postgresql-16
sudo systemctl stop postgresql-16
sudo systemctl status postgresql-16
sudo systemctl disable postgresql-16
sudo systemctl enable postgresql-16
sudo systemctl start postgresql-16
list-units --type=service(list services)
list-units --type=service --state=running(list all running services)
list-units --type=service --state=enabled(
systemctl list-unit-files --type=service(List all installed service files)
#linux disk/storage
df -k
df -h
df -hx tmpfs --total(best)
du -h list space of folders
du -sh lists empty space
du -a | sort -n -r | head -n 20
# display amount of free and used memory in the system
free -hl //display in gigabytes
free -m //display in megabytes

# looking for information in a file or directory
grep 329 si.log
grep -i error filename (ignore case)
grep -c error filename(gives the count of the search critiria)
grep -n error filename(line numbers of the search critiria
grep '^java' application.log //matches start of the line
grep -E '[0-9]+' filename (Matches 1 or more occurrences)
grep -iE 'error|log|info' application.log (matches anyone or all)
grep -E '[0-9]' filename
grep -E '[A-Z]' filename
grep -Ei 'erro?' filename (matches o or 1 occorrence
grep OutOfMemory msi.log
find . -type f -exec grep 'userhome' /dev/null {} +
find "debug" in the dir and sub dir
$find . -name \*.cpp -exec grep -q "debug" '{}' \; -print
E.g: find . -type f -exec grep '100100582803' /dev/null {} +\;
find -name "server.xml" // search subdirectories
find . -name server.xml // search subdirectories
find / -name "server.xml"
find [path] [search_criteria] -exec [command] {} \;
• {}: A placeholder that find automatically replaces with the current file path it found.
• \;: Tells find where the -exec command ends.
find . -type f -name "*.log" -exec grep -iE 'error' {} \;
find . -name \*.cpp -exec grep -q 'include' {} \; -print (print will print the value of {})
#create symbolic links
ln -s fullpath linkname
/home/ragh/Linux(link is created in this dir with name "mylink")
ln -s ~/Linux/playground/text2.txt mylink
unlink mylink(remove sybolic link)
readlink or realpath to show the path of the link
# install new software
sudo dnf upgrade //upgrade all packages
sudo dnf upgrade --refresh
sudo dnf check-update // check for updates
sudo dnf install <package name> //package name from previous command
// In case of failure during upgrade
sudo dnf clean all
sudo rm -rf /var/cache/dnf/*pgdg*
sudo dnf makecache
sudo dnf --disablerepo=* -y install https://postgresql.org
sudo yum list available | grep pgadmin4-9*
sudo yum install pgadmin4-desktop.x86_64

#linux networking
ip a " inet is ip the address of the mechine"
ipconfig " inet is ip the address of the mechine"
ping "Test connection to a server/device"
netdiscover
ss -tulnp //To check open (listening) ports on Linux.(netstat)
sudo ss -tulnp | grep :80

#start or reboot linux server
sudo reboot or shutdown
*****************
#installing software from source

git clone https://github.com/libsdl-org/SDL.git -b SDL2
cd SDL
mkdir build
cd build
../configure
make
sudo make install

# uninstall
sudo make uninstall

**********************************

How to use cmake
*******************************
# Clone this repo
git clone https://gitlab.com/aminosbh/basic-c-sdl-project.git
cd basic-c-sdl-project

# Create a build folder
mkdir build
cd build

# Build
cmake ..
make

# Run
./basic-c-sdl-project



With CMake
from SDL dir for e.g run the following command.it will create build dir automatically
cmake -S . -B build
cmake --build build --parallel
#install in /usr/local dir
sudo cmake --install build --prefix /usr/local
#if cmake fail with sudo 
sudo env "PATH=$PATH" cmake <your-arguments>
# check package ver and location
pkg-config --modversion sdl3
pkg-config --variable=pcfiledir sdl3

# How to Troubleshoot a Slow Linux Server
1)uptime (load avarage in last 1,5,15 mins)
E.g 8.40,4.12,2,05
2)top -c 
press 'P' to sort by CPU usage
press 'M' to sort by Memory usage
press '1' to sort by individual CPU cores
check the process usage in %
3)free -m //check for available memory and swap memory
4)iostat -xz / refresh every one sec to see the spike in real time.
6)ss -s // check for established and timewait parameters




