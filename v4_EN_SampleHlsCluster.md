**[HOME](Home) > [EN](v4_EN_Home) > [Edge Cluster](#)**

# HLS Edge Cluster Example

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v4_EN_SampleHlsCluster)
[![](https://ossrs.net/wiki/images/wechat-badge4.svg)](Contact#wechat)
[![](https://ossrs.net/wiki/images/srs-faq.svg)](https://github.com/ossrs/srs/issues/2716)

Example for HLS Edge Cluster, like to create a CDN to deliver HLS files.

<strong>Suppose the server ip is 192.168.1.170</strong>

<strong>Step 1, Get SRS code.</strong> For detail, read [GIT](v4_EN_Git)

```bash
git clone https://github.com/ossrs/srs
cd srs/trunk
```

Or update the exists code:

```bash
git pull
```

<strong>Step 2, Configure and build SRS.</strong> For detail, read [Build](v4_EN_Build)

```bash
./configure && make
```

<strong>Step 3, Config origin srs, to generate HLS files.</strong> See [HLS](v4_CN_DeliveryHLS).

Please use config `conf/hls.origin.conf`, or create a config file by:

```bash
# conf/hls.origin.conf
listen              1935;
max_connections     1000;
pid                 objs/origin.pid;
srs_log_file        ./objs/origin.log;
http_server {
    enabled         on;
    listen          8080;
}
vhost __defaultVhost__ {
    hls {
        enabled         on;
    }
}
```

<strong>Step 4, Config edge NGINX to deliver HLS files.</strong> See [Nginx for HLS](v4_EN_NginxForHLS).

Save bellow as config, or use `conf/hls.edge.conf`:

```bash
# conf/hls.edge.conf
worker_processes  3;
events {
    worker_connections  10240;
}

http {
    # For Proxy Cache.
    proxy_cache_path  /tmp/nginx-cache levels=1:2 keys_zone=srs_cache:8m max_size=1000m inactive=600m;
    proxy_temp_path /tmp/nginx-cache/tmp; 

    server {
        listen       8081;
        # For Proxy Cache.
        proxy_cache_valid  404      10s;
        proxy_cache_lock on;
        proxy_cache_lock_age 300s;
        proxy_cache_lock_timeout 300s;
        proxy_cache_key $scheme$proxy_host$uri;
        proxy_cache_min_uses 1;

        location ~ /.+/.*\.(m3u8)$ {
           proxy_pass http://127.0.0.1:8080$request_uri;
           # For Proxy Cache.
           proxy_cache srs_cache;
           proxy_cache_valid  200 302  10s;
        }
        location ~ /.+/.*\.(ts)$ {
           proxy_pass http://127.0.0.1:8080$request_uri;
           # For Proxy Cache.
           proxy_cache srs_cache;
           proxy_cache_valid  200 302  60m;
        }
    }
}
```

<strong>Step 5, Start SRS Origin and NGINX Edge Server.</strong>

```bash
./objs/srs -c conf/hls.origin.conf &
./objs/srs -c conf/edge.conf &
```

<strong>Step 6, start encoder.</strong> For detail, read [RTMP](v4_EN_DeliveryRTMP) and [Edge](v4_EN_Edge)

Use FFMPEG to publish stream:

```bash
    for((;;)); do \
        ./objs/ffmpeg/bin/ffmpeg -re -i ./doc/source.flv \
        -c copy \
        -f flv rtmp://192.168.1.170/live/livestream; \
        sleep 1; \
    done
```

Or use FMLE to publish:

```bash
FMS URL: rtmp://192.168.1.170/live
Stream: livestream
```

<strong>Step 7, play RTMP.</strong> For detail, read [RTMP](v4_EN_DeliveryRTMP) and [Edge](v4_EN_Edge)

Origin RTMP url is: `rtmp://192.168.1.170:19350/live/livestream`, User can use vlc to play the RTMP stream. Or, use online SRS player: [srs-player-19350][srs-player-19350]

Edge RTMP url is: `rtmp://192.168.1.170:1935/live/livestream`, User can use vlc to play the RTMP stream. Or, use online SRS player: [srs-player][srs-player]

Note: Please replace all ip 192.168.1.170 to your server ip.

Winlin 2014.11

[nginx]: http://192.168.1.170:8080/nginx.html
[srs-player]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?vhost=__defaultVhost__&autostart=true&server=192.168.1.170&app=live&stream=livestream&port=1935
[srs-player-19350]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?vhost=__defaultVhost__&autostart=true&server=192.168.1.170&app=live&stream=livestream&port=19350
[srs-player-ff]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?vhost=__defaultVhost__&autostart=true&server=192.168.1.170&app=live&stream=livestream_ff
[jwplayer]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?app=live&stream=livestream.m3u8&server=192.168.1.170&port=8080&autostart=true&vhost=192.168.1.170&schema=http&hls_autostart=true&hls_port=8080
[jwplayer-ff]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?app=live&stream=livestream_ff.m3u8&server=192.168.1.170&port=8080&autostart=true&vhost=192.168.1.170&schema=http&hls_autostart=true&hls_port=8080

