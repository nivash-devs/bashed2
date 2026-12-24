journal () {
    last=""

    while IFS="|" read -r hash date message
    do
        if [ "$date" != "$last" ]
        then
            printf "\n\e[36m%s\e[0m\n" "$date"
            last=$date
        fi

        printf "  \e[33m%s\e[0m %s\n" "$hash" "$message"
    done < <(git log --since="$days days ago" --date=short --pretty=tformat:"%h|%ad|%s")

}