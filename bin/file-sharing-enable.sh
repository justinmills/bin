#! /bin/bash

# This enables file sharing so I can connect from my work laptop (typically)
sudo launchctl enable system/com.apple.smbd
sudo launchctl bootstrap system /System/Library/LaunchDaemons/com.apple.smbd.plist
