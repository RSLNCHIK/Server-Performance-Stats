#! /bin/bash

# log_acrive function definition
log_archive() {
    
    local PATH_LOG=$1

    # Check if the directory exists
    if [[ ! -d $PATH_LOG ]]; then
        echo "The path doesn't exist"
        echo "Try again"
        return 1
    fi

    # Check if the rights exists
    if [[ ! -r $PATH_LOG || ! -x $PATH_LOG ]]; then 
        echo "You have no permission to read this directory"
        echo "Try to change the rights"
        return 1
    fi


    echo "==============="
    echo "Archiving the files in the directory..."

    # Set the file name
    local TAR_FILE_NAME="logs_archive_$(date +%Y%m%d_%H%M%S).tar"
    # Set the path to the archive folder
    local ARCHIVE_FOLDER="$HOME/archives"

    # Check the existance of the folder
    if ! mkdir -p "$ARCHIVE_FOLDER"; then
        echo "Couldn't create a folder"
        echo "========================="
        return 1
    fi

    # Create the tar file
    tar --create --verbose --file="$TAR_FILE_NAME" "$PATH_LOG"

    # Check if tar made a great job
    if [[ $? -ne 0 ]]; then
        echo "It can't be archived"
        return 1
    fi

    # Check whether we can enter the directory
    if ! mv "$TAR_FILE_NAME" "$ARCHIVE_FOLDER"; then
        echo "Couldn't move the file in the directory"
        echo "==============================="
        return 1
    fi

    # Compress the file
    gzip "$ARCHIVE_FOLDER/$TAR_FILE_NAME"

    if [[ $? -ne 0 ]]; then
        echo "It can't be compressed"
        echo "Try again"
        return 1
    fi

    # Write in the ARCHIVE.LOG file
    if ! echo "$(date +'%Y-%m-%d %H:%M:%S') - Successfully archived $PATH_LOG" >> "$ARCHIVE_FOLDER/archive.log"; then
        echo "Archive created, but logging failed"
        return 1
    fi


    echo "Successfully archived and compressed"
    echo "==============="

}

if [[ $# -ne 1 ]]; then
    echo "Usage: $0 <log-directory>"
    echo "Try again"
    eixt 1
fi

log_archive "$1"