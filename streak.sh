streak () {
    current=0
    time=$today
    commits_on $time

    if [ $result -eq 0 ]
    then
        time=$(( time - one_day ))
        commits_on $time
    fi

    while [ $result -gt 0 ]
    do 
        current=$(( current + 1))
        time=$(( time - one_day))
        commits_on $time
    done

    longest=0
    run=0
    time=$(date -d  "$first 12:00" +%s)

    while [ $time -le $today ]
    do
        commits_on $time
        if [ $result -gt 0 ]
        then
            run=$(( run + 1))
        else 
            run=0
        fi

        if [ $run -gt $longest ]
        then
            longest=$run
        fi
        time=$(( time + one_day))
    done

    printf "\n\e[32mCurrent streak %s days\e[0m\n" "$current"
    printf "\e[35mLongest streak %s days \e[0m\n\n" "$longest"

}