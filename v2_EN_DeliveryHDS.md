**[HOME](Home) > [EN](v2_EN_Home) > [HDS](#)**

# DeliveryHDS

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v2_EN_DeliveryHDS)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/wechat-badge4.svg)](Contact#wechat)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/srs-faq.svg)](https://github.com/ossrs/srs/issues/2716)

HDS is the Http Dynamic Stream of Adobe，similar to Apple [HLS](v2_EN_DeliveryHLS).

For specification of HDS, read http://www.adobe.com/devnet/hds.html

# Build

We can disable or enable HDS when build SRS, read [Build](v2_EN_Build)

```
./configure --with-hds
```

# Player

The OSMF player can play HDS. For example, use [OSMF player](http://www.ossrs.net/players/osmf.html) to play the following HDS:

```
http://ossrs.net:8081/live/livestream.f4m
```

# HDS Config

The vhost hds.srs.com of conf/full.conf describes the config for HDS:

```
vhost __defaultVhost__ {
    hds {
        # whether hds enabled
        # default: off
        enabled         on;
        # the hds fragment in seconds.
        # default: 10
        hds_fragment    10;
        # the hds window in seconds, erase the segment when exceed the window.
        # default: 60
        hds_window      60;
        # the path to store the hds files.
        # default: ./objs/nginx/html
        hds_path        ./objs/nginx/html;
    }
}
```

The config items are similar to HLS, read [HLS config](v2_EN_DeliveryHLS#hls-config)

Winlin 2015.3
