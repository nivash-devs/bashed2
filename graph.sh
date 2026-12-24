graph() {
    names=(Sun Mon Tue Wed Thu Fri Sat)
    weekday=$(date +%w)
    start=$(( today - (weekday + 19 * 7) * one_day ))

    for row in {0..6}
    do
        printf "%s " "${names[$row]}"

        for week in {0..19}
        do
            time=$(( start + (week * 7 + row) * one_day))
            commits_on $time

            if [ $time -gt $today ]
            then
                color=0
            elif [ $result -ge 5 ]
            then    
                color="48;5;46"
            elif [ $result -ge 1 ]
            then
                color="48;5;28"
            else
                color="48;5;236"
            fi

            printf "\e[%sm  \e[0m" "$color"
        done
        echo
    done
}