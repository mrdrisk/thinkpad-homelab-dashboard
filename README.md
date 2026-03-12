# ThinkPad Homelab Dashboard

A lightweight homelab dashboard built on an old Lenovo ThinkPad E580 running Fedora Linux.

## Stack

- Fedora Linux
- Podman
- nginx container
- Static HTML/CSS dashboard

## Purpose

This project is part of my hands-on Linux and homelab learning.  
The goal is to build practical skills in:

- Linux system administration
- containers with Podman
- SELinux-aware bind mounts
- local web hosting
- self-hosted service dashboards

## Features

- Lightweight homelab dashboard served from an nginx container
- Live system stats generated from shell scripts
- Podman-based deployment on Fedora Linux
- systemd user services for automatic startup
- Designed for low-spec older hardware

## Live Metrics Displayed

- Hostname
- Uptime
- Load average
- Memory usage
- Disk usage
- Kernel version
- Dashboard container status

## Services

## Run

```bash
./run.sh
