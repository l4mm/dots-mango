#!/bin/sh
# Used physical RAM: MemTotal - MemAvailable, rounded down to MiB.
awk '/^MemTotal:/ {total=$2} /^MemAvailable:/ {available=$2} END {if (total > 0) printf "%04d mb\n", (total-available)/1024; else print "0000 mb"}' /proc/meminfo
