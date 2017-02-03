**[HOME](Home) > [EN(3.0)](v3_EN_Home) > [Log Rotate](#)**

# LogRotate

SRS always writes log to a single log file `srs.log`, so it will become very larger. We can use rotate the log to zip or remove it.

1. First, move the log file to another tmp log file:
```
mv objs/srs.log /tmp/srs.`date +%s`.log
```
1. Then, send signal to SRS. SRS will close the previous file fd and reopen the log file:
```
killall -s SIGUSR1
```
1. Finally, zip or remove the tmp log file.

Winlin 2016.12
