#! /bin/bash

# function definition to count the requests
requests_counter() {

    # The first parameter
    local LOG_DATE=$1

    echo "Top 5 IP addresses with the most requests:"

    # The first column cut out sort, count for each row the number of occurances, sort rekursiv, print the first 5 rows in the appropriate format
    awk '{print $1}' "$LOG_DATE" | sort -n | uniq -c | sort -nr | head -n 6 | awk '{print $2 " - " $1 " requests"}'

}

# Top 5 most requested paths
requests_path_counter() {

    # The first parameter
    local LOG_DATE=$1

    echo "Top 5 most requested paths:"

    awk '{print $7}' "$LOG_DATE" | sort | uniq -c | sort -nr | head -n 6 | awk '{print $2 " - " $1 " requests"}'

}


# Top 5 response status codes
requests_status_counter() {
    
    # The first parameter
    local LOG_DATE=$1

    echo "Top 5 response status codes"

    grep -oE 'HTTP/1\.1" [0-9]{3}' "$LOG_DATE" | sort -k 2,2 | uniq -c | sort -nr | head -n 6 | awk '{print $3 " - " $1 " requests"}'

}

# nginx log function definition
nginx_log_analyser() {

    local ARG=$1

    requests_counter "$ARG"

    requests_path_counter "$ARG"

    requests_status_counter "$ARG"

}

# Check the number of arguments
    if [[ $# -ne 1 ]]; then
        echo "only one parameter"
        echo "======="
        exit 1
    fi

nginx_log_analyser "$1"