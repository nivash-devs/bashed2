one_day=86400
today=$(data -d "12:00" +%s)
declare -A count

count_commits() {
    while read -r data
    do 
        count [$date]=$(( ${count[$date]:-0} + 1))
        first=$date
    done < <(git lof --date=short --pretty=tformat:"%ad" |
sort -r)
}

commits_on() {
    printf -v key "%(%Y-%m-%d)T" "$1"
    result=${count[$key]:-0}
}

