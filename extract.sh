#!/bin/bash

# This script takes an archive or compressed file and a hash file as input.
# It decompresses/extracts the archive based on its extension. 
# It then hashes the extracted file and checks whether the result equals the hash file.

ARCHIVE=$1
FILE="${ARCHIVE%.*}"
HASH=$2

if [[ ! -f $ARCHIVE ]]; then
    echo "ERROR: archive does not exist: $ARCHIVE"
    exit 1
fi

if [[ ! -f $HASH ]]; then
    echo "ERROR: hash does not exist: $HASH"
    exit 1
fi

if [[ "$ARCHIVE" == *.gz ]]; then
    # decompress with gzip
    echo "decompressing with gzip"
    gunzip $ARCHIVE
elif [[ "$ARCHIVE" == *.xz ]]; then
    # decompress with xz
    echo "decompressing with xz"
    unxz $ARCHIVE
elif [[ "$ARCHIVE" == *.bz2 ]]; then
    # decompress with bzip2
    echo "decompressing with bzip2"
    bunzip2 $ARCHIVE
elif [[ "$ARCHIVE" == *.zip ]]; then
    # decompress with unzip, -o means overwrite
    echo "decompressing with zip"
    unzip -o $ARCHIVE
elif [[ "$ARCHIVE" == *.tar ]]; then
    # extract with tar
    echo "decompressing with tar"
    tar -xzf $ARCHIVE
else
    echo "ERROR: invalid archive format: $ARCHIVE"
    exit 1
fi

# check the file against the hash file
# this prints OK if they match and FAILED if they don't
echo "checking the md5 hash"
md5sum -c $HASH

