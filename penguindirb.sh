#!/bin/bash
if ! command -v boxes >/dev/null 2>&1; then
    echo -e "${YELLOW} INSTALL DEPENDENCES 'BOXES'FOR THE FIRST TIME...${RESET}"
    sudo apt-get update --qq && sudo apt-get install -y boxes >/dev/null 2>&1
fi




RED='\033[1;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
BLUE='\033[1;34m'
PURPLE='\033[1;35m'
CYAN='\033[1;36m'
WHITE='\033[1;37m'
RESET='\033[0m'



clear
  
echo -e "${CYAN}"
cat << "EOF"
                               _             _ _      _     
 _ __   ___ _ __   __ _ _   _(_)_ __     __| (_)_ __| |__  
| '_ \ / _ \ '_ \ / _` | | | | | '_ \   / _` | | '__| '_ \ 
| |_) |  __/ | | | (_| | |_| | | | | | | (_| | | |  | |_) |
| .__/ \___|_| |_|\__, |\__,_|_|_| |_|  \__,_|_|_|  |_.__/ 
|_|               |___/                                    
EOF
echo -e "${PURPLE}           >> Web directory scanner|By penguin << ${RESET} \n"

echo -e "${GREEN}you like my first project? thanks everyone ${RESET}\n" |boxes -d tux


echo -ne "${WHITE}add your website:(ex:https://site)"
read website
echo -e "${BLUE}type request:(ex:php)"
read request

while true; do
echo -e "${PURPLE}====MENU-LIST====${RESET}"
echo -e "${YELLOW}1.use your list:${RESET}"
echo -e "${GREEN}2.list ready: ${RESET}"
read -p "choose an option: " options

if [ -z "$options" ]; then
    echo -e "${RED} [-]you dont choose nothing,choose an option,bro."
    continue
fi 

case $options in
   1)
     read -p "your list:" file
     break
     ;;

   2)
     echo -e "${blue}best choose of your life,LETS GOOO..."
     file="$(dirname "$O")/penguin.txt"
     break   
     ;;
      *) 
        echo "invalid option."
        ;;
   esac 
done
 
if [ ! -f "$file" ]; then
   echo "[-]file '$file' not found"
   exit 1
fi

for words in $(cat $file); do
    answer=$(curl -s -o /dev/null -H "User-Agent: Atackpentest" -w " %{http_code}" "https:// $website/$words.$request" )
    if [ "$answer" == 200 ]
then
    echo "directory found:$website/$words"
fi
done
echo -e "\n${RED} [+]scan finished! ${RESET} "
