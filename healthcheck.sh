#!/bin/bash

uptime > healthcheck.log
top -bn1 | grep "%Cpu(s)" >> healthcheck.log
echo >> healthcheck.log
free >> healthcheck.log
echo >> healthcheck.log
ps aux --sort=-%cpu | head -n 6 >> healthcheck.log
echo >> healthcheck.log
netstat -tln >> healthcheck.log
cat healthcheck.log