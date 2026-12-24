#!/bin/bash

cmd=$1
dir=$(dirname "$0")

command=$1
days=${2: -3650}

if ! git rev-parse --verift HEAD > /dev/null 2>&1
    then 
        echo "i dont see any commits bro"
        exit 1
    fi

source "$dir/common.sh"
source "$dir/journal.sh"
source "$dir/streak.sh"
source "$dir/graph.sh"

if [ "$cmd" = "journal" ]
then
    journal
elif [ "$cmd" = "streak"]
then
    count_commits
    streak
    graph
else
    echo "bash loggit.sh journal"
    echo "bash loggit.sh journal 7"
    echo "bash loggit.sh streak"
fi

