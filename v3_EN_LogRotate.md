**[HOME](Home) > [EN(3.0)](v3_EN_Home) > [Log Rotate](#)**

# LogRotate

![](http://ossrs.net:8000/gif/v1/sls.gif?site=github.com&path=/wiki/v3_EN_LogRotate)
[![](https://cloud.githubusercontent.com/assets/2777660/22814959/c51cbe72-ef92-11e6-81cc-32b657b285d5.png)](https://github.com/ossrs/srs/wiki/v1_CN_Contact#wechat)

SRS always writes log to a single log file `srs.log`, so it will become very larger. We can use rotate the log to zip or remove it.

1. First, move the log file to another tmp log file:```mv objs/srs.log /tmp/srs.`date +%s`.log```
1. Then, send signal to SRS. SRS will close the previous file fd and reopen the log file:```killall -s SIGUSR1```
1. Finally, zip or remove the tmp log file.

## Use logrotate

Recommend to use [logrotate](https://www.jianshu.com/p/ec7f1626a3d3) to manage log files.

1. Install logrotate:

```
sudo yum install -y logrotate
```

1. Config logrotate to manage SRS log file:

```
cat << END > /etc/logrotate.d/srs
/usr/local/srs/objs/srs.log {
    daily
    dateext
    compress
    rotate 7
    size 1024M
    sharedscripts
    postrotate
        kill -USR1 \`cat /usr/local/srs/objs/srs.pid\`
    endscript
}
END
```

> Note: Run logrotate manually by `logrotate -f /etc/logrotate.d/srs`

Winlin 2016.12
