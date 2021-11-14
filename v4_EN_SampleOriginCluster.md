**[HOME](Home) > [CN](v4_EN_Home) > [Origin Cluster](#)**

# RTMP Origin Cluster

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v4_EN_SampleOriginCluster)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/wechat-badge4.svg)](Contact#wechat)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/srs-faq.svg)](https://github.com/ossrs/srs/issues/2716)

RTMP Origin Cluster is a powerful feature for huge pushing streams,
we could use RTMP Origin Cluster and RTMP Edge Cluster together,
to support huge pushing and pulling streams.

<strong>Suppose your server is: 192.168.1.170</strong>

<strong>Step 1: Get SRS</strong>, for more information please read [here](v4_EN_Git)

```bash
git clone https://github.com/ossrs/srs
cd srs/trunk
```

Or update your repository:

```bash
git pull
```

<strong>Step 2: Build SRS</strong>, for more information please read [here](v4_EN_Build)

```bash
./configure && make
```

<strong>Step 3: Config the first origin, Origin ServerA</strong>, for more information please read [here](v4_EN_OriginCluster)

You can use the file `conf/origin.cluster.serverA.conf`, or write your own:

```bash
# conf/origin.cluster.serverA.conf
listen              19350;
max_connections     1000;
daemon              off;
srs_log_tank        console;
pid                 ./objs/origin.cluster.serverA.pid;
http_api {
    enabled         on;
    listen          9090;
}
vhost __defaultVhost__ {
    cluster {
        mode            local;
        origin_cluster  on;
        coworkers       127.0.0.1:9091;
    }
}
```

<strong>Step 4: Config the second origin, Origin ServerB</strong>, for more information please read [here](v4_EN_OriginCluster)

You can use the file `conf/origin.cluster.serverB.conf`, or write your own:

```bash
# conf/origin.cluster.serverB.conf
listen              19351;
max_connections     1000;
daemon              off;
srs_log_tank        console;
pid                 ./objs/origin.cluster.serverB.pid;
http_api {
    enabled         on;
    listen          9091;
}
vhost __defaultVhost__ {
    cluster {
        mode            local;
        origin_cluster  on;
        coworkers       127.0.0.1:9090;
    }
}
```

<strong>Step 5: Config edge server, which pulls streams from Origin Servers</strong>, for more information please read [here](v4_EN_OriginCluster)

You can use the file `conf/origin.cluster.edge.conf`, or write your own:

```bash
# conf/origin.cluster.edge.conf
listen              1935;
max_connections     1000;
pid                 objs/edge.pid;
daemon              off;
srs_log_tank        console;
vhost __defaultVhost__ {
    cluster {
        mode            remote;
        origin          127.0.0.1:19351 127.0.0.1:19350;
    }
}
```

<strong>Step 6: Start SRS servers</strong>, for more information please read [here](v4_EN_OriginCluster)

```bash
./objs/srs -c conf/origin.cluster.serverA.conf &
./objs/srs -c conf/origin.cluster.serverB.conf &
./objs/srs -c conf/origin.cluster.edge.conf &
```

<strong>Step 7: Push stream to any Origin Server</strong>, for more information please read [here](v4_EN_OriginCluster)

By FFMEPG: 

```bash
    for((;;)); do \
        ./objs/ffmpeg/bin/ffmpeg -re -i ./doc/source.200kbps.768x320.flv \
        -vcodec copy -acodec copy \
        -f flv -y rtmp://192.168.1.170:19350/live/livestream; \
        sleep 1; \
    done
```

Or FMLE:

```bash
FMS URL: rtmp://192.168.1.170:19350/live
Stream: livestream
```

<strong>Step 8: Play RTMP stream from Edge server</strong>, for more information please read [here](v4_EN_OriginCluster)

RTMP URL is: `rtmp://192.168.1.170/live/livestream`, you can choose VLC, or only player [srs-player][srs-player].

> Remark: Replace the IP `192.168.1.170` to your server IP.

Winlin 2018.2

[nginx]: http://192.168.1.170:8080/nginx.html
[srs-player]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?vhost=__defaultVhost__&autostart=true&server=192.168.1.170&app=live&stream=livestream&port=1935
[srs-player-19350]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?vhost=__defaultVhost__&autostart=true&server=192.168.1.170&app=live&stream=livestream&port=19350
[srs-player-ff]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?vhost=__defaultVhost__&autostart=true&server=192.168.1.170&app=live&stream=livestream_ff
[jwplayer]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?app=live&stream=livestream.m3u8&server=192.168.1.170&port=8080&autostart=true&vhost=192.168.1.170&schema=http&hls_autostart=true&hls_port=8080
