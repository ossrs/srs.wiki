**[HOME](Home) > [CN](v4_CN_Home) > [SRT](v4_CN_SRTWiki) > [SRT Sample](#)**

# SRT deploy example

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v4_CN_SampleSRT)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/wechat-badge4.svg)](Contact#wechat)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/srs-faq.svg)](https://github.com/ossrs/srs/issues/2716)

> Note: 如果觉得Github的Wiki访问太慢，可以访问 [Gitee](https://gitee.com/ossrs/srs/wikis/v4_CN_SampleSRT) 镜像。

SRS支持SRT的详细步骤。<br/>
了解更多的srt，请访问[srt wiki](v4_CN_SRTWiki)。 <br/>

<strong>假设服务器的IP是：192.168.1.170</strong>

<strong>第一步，获取SRS。</strong>详细参考[GIT获取代码](v4_CN_Git)

```bash
git clone https://github.com/ossrs/srs
cd srs/trunk
```

或者使用git更新已有代码：

```bash
git pull
```

<strong>第二步，编译SRS。</strong>详细参考[Build](v4_CN_Build)

```bash
./configure --srt=on && make
```

> 备注：推荐使用[srs-docker](https://github.com/ossrs/srs/issues/1147#issuecomment-577951899)启动SRS和运行FFMPEG。

<strong>第三步，编写SRS配置文件。</strong>详细参考[SRT](v4_CN_SRTWiki)。

将以下内容保存为文件，譬如`conf/srt.conf`，服务器启动时指定该配置文件(srs的conf文件夹有该文件)。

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

> Note: 关于SRT更多的详细配置参数，参考[SRT Parameters](v4_CN_SRTParams)。

> Note: 关于SRT的讨论可以参考[#1147](https://github.com/ossrs/srs/issues/1147#issuecomment-577469119)。

<strong>第四步，启动SRS。</strong>

```bash
./objs/srs -c conf/srt.conf
```

<strong>第五步，启动推流编码器。</strong>

使用FFMPEG命令推流：

```bash
    for((;;)); do \
        ./objs/ffmpeg/bin/ffmpeg -re -i ./doc/source.200kbps.768x320.flv \
        -vcodec copy -acodec copy \
        -f mpegts "srt://127.0.0.1:10080?streamid=#!::h=live/livestream,m=publish"; \
        sleep 1; \
    done
```

生成的流地址为：
* RTMP流地址为：`rtmp://192.168.1.170/live/livestream`

<strong>第六步，观看RTMP流。</strong>

RTMP流地址为：`rtmp://192.168.1.170/live/livestream`

可以使用VLC观看。

或者使用在线SRS播放器播放：[srs-player][srs-player]

Winlin 2020.01

[nginx]: http://192.168.1.170:8080/nginx.html
[srs-player]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?vhost=__defaultVhost__&autostart=true&server=192.168.1.170&app=live&stream=livestream&port=1935
[srs-player-19350]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?vhost=__defaultVhost__&autostart=true&server=192.168.1.170&app=live&stream=livestream&port=19350
[srs-player-ff]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?vhost=__defaultVhost__&autostart=true&server=192.168.1.170&app=live&stream=livestream_ff
[jwplayer]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?app=live&stream=livestream.m3u8&server=192.168.1.170&port=8080&autostart=true&vhost=192.168.1.170&schema=http&hls_autostart=true&hls_port=8080
[HLS-Audio-Only]: https://github.com/ossrs/srs/wiki/v4_CN_DeliveryHLS#hlsaudioonly
