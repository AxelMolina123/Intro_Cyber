#!/bin/bash

# This script takes a file and a compression type as input.
# The compression type must be GZIP, XZ, BZIP2, ZIP, or TAR.
# It computes an MD5 hash of the file, then compresses the file using the requested
# compression type.

FILE=$1
ARCHIVE=$FILE.tar
ZIP=$FILE.zip
HASH=$FILE.md5
COMPRESSION=$2

if [[ ! -f $FILE ]]; then
    echo "ERROR: file does not exist: $FILE"
    exit 1
fi

# get the md5 hash of the file and save it in the hash file
echo "making the md5 hash"
md5sum $FILE > $HASH

if [[ "$COMPRESSION" == GZIP ]]; then
    # compress the file with gzip
    echo "compressing with gzip"
    gzip $FILE
elif [[ "$COMPRESSION" == XZ ]]; then
    # compress the file with xz
    echo "compressing with xz"
    xz $FILE
elif [[ "$COMPRESSION" == BZIP2 ]]; then
    # compress the file with bzip2
    echo "compressing with bzip2"
    bzip2 $FILE
elif [[ "$COMPRESSION" == ZIP ]]; then
    # compress the file into the zip file with zip
    echo "compressing with zip"
    zip $ZIP $FILE
elif [[ "$COMPRESSION" == TAR ]]; then
    # compress the file into the tar file with tar
    echo "compressing with tar"
    tar -czf $ARCHIVE $FILE
else
    echo "ERROR: invalid compression format: $COMPRESSION"
    exit 1
fi

