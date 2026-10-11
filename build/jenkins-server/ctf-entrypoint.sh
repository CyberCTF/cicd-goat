#!/bin/sh
# CyberCTF per-player flag, added by the overlay (upstream's image is unchanged).
# Cheshire Cat's flag5 is a file on the Jenkins controller, /var/jenkins_home/flag5.txt. At every
# start this wrapper writes the player's flag there (CTF_FLAG_CHESHIRE_CAT, given by the
# launcher; else upstream's flag), then starts Jenkins exactly as upstream's image does.
dev='6B31A679-6D70-469D-9F8D-6D6E80B3C29C'
printf '%s\n' "${CTF_FLAG_CHESHIRE_CAT:-$dev}" > /var/jenkins_home/flag5.txt
unset CTF_FLAG_CHESHIRE_CAT
exec /var/jenkins_home/run.sh "$@"
