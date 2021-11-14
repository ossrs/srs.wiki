**[HOME](Home) > [EN](v4_EN_Home) > [Build](#)**

# Build SRS

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v4_EN_Build)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/wechat-badge4.svg)](Contact#wechat)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/srs-faq.svg)](https://github.com/ossrs/srs/issues/2716)

You can directly use the release binaries, or build SRS step by step. See: [Github: release](http://ossrs.net/srs.release/releases/) or [Mirror of China: release](http://www.ossrs.net/srs.release/releases/)

## OS

* <strong>CentOS6/CentOS7</strong> is recommended.
* Use [srs-docker](https://github.com/ossrs/srs-docker/tree/dev) to build SRS.
* Use [srs-docker](https://github.com/ossrs/srs-docker) to run SRS.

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

Publish RTMP, please read: [Usage: RTMP](v4_EN_SampleRTMP)

More usages, please read: [Usage](https://github.com/ossrs/srs/tree/3.0release#usage)

For service management, please read [Service](v4_EN_LinuxService).

Run SRS in docker, please read [srs-docker](https://github.com/ossrs/srs-docker#usage)

## ARM

It's also ok to directly build on ARM server.

For ARM/MIPS or crossbuild, please read [here](v4_EN_SrsLinuxArm).

Winlin 2014.11
