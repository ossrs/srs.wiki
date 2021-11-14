**[HOME](Home) > [EN](v2_EN_Home) > [Build](#)**

# Build SRS

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v2_EN_Build)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/wechat-badge4.svg)](Contact#wechat)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/srs-faq.svg)](https://github.com/ossrs/srs/issues/2716)

You can directly use the release binaries, or build SRS step by step. See: [Github: release](http://ossrs.net/srs.release/releases/) or [Mirror of China: release](http://www.ossrs.net/srs.release/releases/)

## OS

* <strong>Centos6.x/Ubuntu12</strong> is proved for Usage of README.
* Recomment to use <strong>Centos6.x/Ubuntu12</strong> for demo of SRS, because it's complex to compile FFMPEG.
* Turn some features off when you need to compile SRS on other OS.

## Iptables and Selinux

Sometimes the stream play failed, but without any error message, or server cann't connect to. Please check the iptables and selinux.

Turn off iptables:

```bash
# disable the firewall
sudo /etc/init.d/iptables stop
sudo /sbin/chkconfig iptables off
```

Disable the selinux, to run `getenforce` to ensure the result is `Disabled`:

1. Edit the config of selinux: `sudo vi /etc/sysconfig/selinux`
1. Change the SELINUX to disabled: `SELINUX=disabled`
1. Rebot: `sudo init 6`

## Build and Run SRS

It's very easy to build SRS:

```
./configure && make
```

Also easy to start SRS:

```bash
./objs/srs -c conf/srs.conf
```

Publish RTMP, please see: [Usage: RTMP](v2_EN_SampleRTMP)

More usages, please see: [Usage](https://github.com/ossrs/srs/tree/2.0release#usage)

Winlin 2014.11
