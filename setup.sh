#!/bin/bash

# This script creates three users, sets up their folders,
# and demonstrates hard and symbolic links.
# Run it with: sudo bash setup.sh

# Username array
usernames=("user1" "user2" "user3")

# Loop through the array: delete old users and home directories, then recreate them
for username in "${usernames[@]}"
do
    echo "Setting up $username..."
    sudo rm -rf "/home/$username"
    sudo userdel "$username"
    sudo useradd -m "$username"

    echo "Created user $username with a home directory"

    # Create the homework and projects directories
   sudo mkdir "/home/$username/homework"
   sudo mkdir "/home/$username/projects"
   sudo echo "Created homework and projects for $username"
done

# Create homework1 in user1's homework directory with the line "My Answers"
echo "Creating homework1 for user1..."
echo "My Answers" > /home/user1/homework/homework1

# Hard link: user2's homework1 points to user1's homework1
echo "Creating hard link for user2..."
sudo ln /home/user1/homework/homework1 /home/user2/homework/homework1

# Symbolic link: user3's homework1 points to user1's homework1
echo "Creating symbolic link for user3..."
sudo ln -s /home/user1/homework/homework1 /home/user3/homework/homework1

# Print the contents of homework1 for each user
for username in "${usernames[@]}"
do
    echo "Contents of homework1 for $username:"
    sudo cat "/home/$username/homework/homework1"
done
