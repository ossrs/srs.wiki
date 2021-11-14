**[HOME](Home) > [EN](v4_EN_Home) > [SRT](v4_EN_SRTWiki) > [SRT Sample](#)**

# SRT deploy example

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v4_EN_SampleSRT)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/wechat-badge4.svg)](Contact#wechat)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/srs-faq.svg)](https://github.com/ossrs/srs/issues/2716)

Delivery SRT by SRS:

<strong>Suppose the server ip is 192.168.1.170</strong>

<strong>Step 1, get SRS.</strong> For detail, read [GIT](v4_EN_Git)

```bash
git clone https://github.com/ossrs/srs
cd srs/trunk
```

Or update the exists code:

```bash
git pull
```

<strong>Step 2, build SRS.</strong> For detail, read [Build](v4_EN_Build)

```bash
./configure --srt=on && make
```

> Remark: Recommend [srs-docker](https://github.com/ossrs/srs/issues/1147#issuecomment-577951899) to run SRS and FFMPEG.

<strong>Step 3, config srs.</strong> Please read [SRT](v4_EN_SRTWiki).

Save bellow as config, or use `conf/srt.conf`:

```bash
# conf/srt.conf
listen              1935;
max_connections     1000;
daemon              off;
srs_log_tank        console;
srt_server {
    enabled on;
    listen 10080;
}
vhost __defaultVhost__ {
}
```

> Note: About more parameters, please see [SRT Parameters](v4_EN_SRTParams).

> Note: More discussion about SRT, please read [#1147](https://github.com/ossrs/srs/issues/1147#issuecomment-577469119).

<strong>Step 4, start srs.</strong>

```bash
./objs/srs -c conf/srt.conf
```

<strong>Step 5, start encoder.</strong>

Use FFMPEG to publish stream:

```bash
    for((;;)); do \
        ./objs/ffmpeg/bin/ffmpeg -re -i ./doc/source.200kbps.768x320.flv \
        -vcodec copy -acodec copy \
        -f mpegts "srt://192.168.1.170:10080?streamid=live/livestream?m=push"; \
        sleep 1; \
    done
```

The stream in SRS:
* RTMP url：`rtmp://192.168.1.170/live/livestream`

<strong>Step 6, play RTMP stream.</strong>

RTMP url is: `rtmp://192.168.1.170:1935/live/livestream`

User can use vlc to play the RTMP stream.

Or, use online SRS player: [srs-player][srs-player]

Note: Please replace all ip 192.168.1.170 to your server ip.

Winlin 2020.01

[nginx]: http://192.168.1.170:8080/nginx.html
[srs-player]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?vhost=__defaultVhost__&autostart=true&server=192.168.1.170&app=live&stream=livestream&port=1935
[srs-player-19350]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?vhost=__defaultVhost__&autostart=true&server=192.168.1.170&app=live&stream=livestream&port=19350
[srs-player-ff]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?vhost=__defaultVhost__&autostart=true&server=192.168.1.170&app=live&stream=livestream_ff
[jwplayer]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?app=live&stream=livestream.m3u8&server=192.168.1.170&port=8080&autostart=true&vhost=192.168.1.170&schema=http&hls_autostart=true&hls_port=8080
[jwplayer-ff]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?app=live&stream=livestream_ff.m3u8&server=192.168.1.170&port=8080&autostart=true&vhost=192.168.1.170&schema=http&hls_autostart=true&hls_port=8080
[HLS-Audio-Only]: https://github.com/ossrs/srs/wiki/v4_EN_DeliveryHLS#hlsaudioonly
