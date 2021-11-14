**[HOME](Home) > [EN](v2_EN_Home) > [HLS](#)**

# HLS deploy example

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v2_EN_SampleHLS)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/wechat-badge4.svg)](Contact#wechat)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/srs-faq.svg)](https://github.com/ossrs/srs/issues/2716)

This article use NGINX to delivery HLS files, user can use SRS to delivery, please read [v2_EN_SampleHTTP](v2_EN_SampleHTTP).

To deploy HLS on SRS:

<strong>Suppose the server ip is 192.168.1.170</strong>

<strong>Step 1, get SRS.</strong> For detail, read [GIT](v2_EN_Git)

```bash
git clone https://github.com/ossrs/srs
cd srs/trunk
```

Or update the exists code:

```bash
git pull
```

<strong>Step 2, build SRS.</strong> For detail, read [Build](v2_EN_Build)

```bash
./configure --with-nginx && make
```

<strong>Step 3, start nginx to delivery hls(m3u8+ts).</strong> For detail, read [HLS](v2_EN_DeliveryHLS)

```bash
sudo ./objs/nginx/sbin/nginx
```

Note: Ensure nginx is ok, to access [nginx][nginx].

<strong>Step 4, config srs.</strong> For detail, read [HLS](v2_EN_DeliveryHLS)

Save bellow as config, or use `conf/hls.conf`:

```bash
# conf/hls.conf
listen              1935;
max_connections     1000;
vhost __defaultVhost__ {
    hls {
        enabled         on;
        hls_path        ./objs/nginx/html;
        hls_fragment    10;
        hls_window      60;
    }
}
```

Note: The hls_path must exists, srs never create it. For detail, 
read [HLS](v2_EN_DeliveryHLS)

<strong>Step 5, start srs.</strong> For detail, read [HLS](v2_EN_DeliveryHLS)

```bash
./objs/srs -c conf/hls.conf
```

<strong>Step 6, start encoder.</strong> For detail, read [HLS](v2_EN_DeliveryHLS)

Use FFMPEG to publish stream:

```bash
    for((;;)); do \
        ./objs/ffmpeg/bin/ffmpeg -re -i ./doc/source.200kbps.768x320.flv \
        -vcodec copy -acodec copy \
        -f flv -y rtmp://192.168.1.170/live/livestream; \
        sleep 1; \
    done
```

Or use FMLE(which support h.264+aac) to publish, read 
[Transcode2HLS](v2_EN_SampleTranscode2HLS)：

```bash
FMS URL: rtmp://192.168.1.170/live
Stream: livestream
```

The stream in SRS:
* RTMP url：`rtmp://192.168.1.170/live/livestream`
* HLS url： `http://192.168.1.170/live/livestream.m3u8`

<strong>Step 7, play RTMP stream.</strong> For detail, read [HLS](v2_EN_DeliveryHLS)

RTMP url is: `rtmp://192.168.1.170:1935/live/livestream`

User can use vlc to play the RTMP stream.

Or, use online SRS player: [srs-player][srs-player]

Note: Please replace all ip 192.168.1.170 to your server ip.

<strong>Step 8, play HLS stream.</strong> For detail, read [HLS](v2_EN_DeliveryHLS)

HLS url： `http://192.168.1.170/live/livestream.m3u8`

User can use vlc to play the HLS stream.

Or, use online SRS player：[srs-player][jwplayer]

Note: Please replace all ip 192.168.1.170 to your server ip.

Note: VLC can not play the pure audio stream, while jwplayer can.

For detail about pure audio HLS, read [HLS audio only][HLS-Audio-Only]

Winlin 2014.11

[nginx]: http://192.168.1.170:8080/nginx.html
[srs-player]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?vhost=__defaultVhost__&autostart=true&server=192.168.1.170&app=live&stream=livestream&port=1935
[srs-player-19350]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?vhost=__defaultVhost__&autostart=true&server=192.168.1.170&app=live&stream=livestream&port=19350
[srs-player-ff]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?vhost=__defaultVhost__&autostart=true&server=192.168.1.170&app=live&stream=livestream_ff
[jwplayer]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?app=live&stream=livestream.m3u8&server=192.168.1.170&port=8080&autostart=true&vhost=192.168.1.170&schema=http&hls_autostart=true&hls_port=8080
[jwplayer-ff]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?app=live&stream=livestream_ff.m3u8&server=192.168.1.170&port=8080&autostart=true&vhost=192.168.1.170&schema=http&hls_autostart=true&hls_port=8080
[HLS-Audio-Only]: https://github.com/ossrs/srs/wiki/v2_EN_DeliveryHLS#hlsaudioonly
