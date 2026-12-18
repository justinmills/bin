#! /bin/bash

# This disables file sharing that I typically use to backup my work computer
sudo launchctl disable system/com.apple.smbd
sudo launchctl bootout system/com.apple.smbd
