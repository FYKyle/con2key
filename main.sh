#!/bin/bash
# CON2KEY 
# FYKsKyle 02.08.2026 
# ---- 
# tool used in conjunction with antimicrox to pick profiles faster 
#--- set up --- 
PROFILEDIR=$HOME/.config/antimicrox
#---
while getopts "p:l:s" OPTION; do
	case $OPTION in 
		p) #profile set
		profile_args=($OPTARG)
		IFS=' '
		profilenum=${profile_args[1]}
		profile=${profile_args[0]}
		echo "echo $profile && nohup antimicrox --hidden --profile $PWD/$profile & disown" > $PROFILEDIR/antimicrox-profile$profilenum
		;;
		s) #stop antimicrox
		pkill antimicrox
		;;
		l) #load profile number ($OPTARG)
		source $PROFILEDIR/antimicrox-profile$OPTARG
		;;
	esac
done
