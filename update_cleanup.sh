#!/bin/bash
# System Update and Cleanup - Day 2
if command -v apt >/dev/null 2>&1; then
  sudo apt update -y && sudo apt upgrade -y
  sudo apt autoremove -y && sudo apt clean
fi
sudo rm -rf /tmp/* /var/tmp/* 2>/dev/null || true
echo "✅ System updated and cleaned successfully."
