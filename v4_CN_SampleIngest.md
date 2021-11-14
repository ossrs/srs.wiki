**[HOME](Home) > [CN](v4_CN_Home) > [Ingest](#)**

# Ingest采集实例

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v4_CN_SampleIngest)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/wechat-badge4.svg)](Contact#wechat)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/srs-faq.svg)](https://github.com/ossrs/srs/issues/2716)

> Note: 如果觉得Github的Wiki访问太慢，可以访问 [Gitee](https://gitee.com/ossrs/srs/wikis/v4_CN_SampleIngest) 镜像。

SRS启动后，自动启动Ingest开始采集file/stream/device，并将流推送到SRS。详细规则参考：[Ingest](v4_CN_Ingest)，本文列出了具体的部署的实例。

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
./configure --ffmpeg-tool=on && make
```

> 注意：需要自己下载和安装FFmpeg，请看[Download](https://ffmpeg.org/download.html)。

> 注意：若执行失败，请查看日志，确认FFmpeg路径是SRS能检测到的。

<strong>第三步，编写SRS配置文件。</strong>详细参考[Ingest](v4_CN_Ingest)

将以下内容保存为文件，譬如`conf/ingest.conf`，服务器启动时指定该配置文件(srs的conf文件夹有该文件)。

```bash
# conf/ingest.conf
listen              1935;
max_connections     1000;
vhost __defaultVhost__ {
    ingest livestream {
        enabled      on;
        input {
            type    file;
            url     ./doc/source.200kbps.768x320.flv;
        }
        ffmpeg      ./objs/ffmpeg/bin/ffmpeg;
        engine {
            enabled          off;
            output          rtmp://127.0.0.1:[port]/live?vhost=[vhost]/livestream;
        }
    }
}
```

> 注意：请检查软链接`./objs/ffmpeg/bin/ffmpeg`是否正常，也可以直接改成你安装的FFmpeg的路径。

<strong>第四步，启动SRS。</strong>详细参考[Ingest](v4_CN_Ingest)

```bash
./objs/srs -c conf/ingest.conf
```

涉及的流包括：
* 采集的流：rtmp://192.168.1.170:1935/live/livestream

<strong>第五步，观看RTMP流。</strong>详细参考[Ingest](v4_CN_Ingest)

RTMP流地址为：`rtmp://192.168.1.170/live/livestream`

可以使用VLC观看。

或者使用在线SRS播放器播放：[srs-player][srs-player]

备注：请将所有实例的IP地址192.168.1.170都换成部署的服务器IP地址。

Winlin 2014.4

[nginx]: http://192.168.1.170:8080/nginx.html
[srs-player]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?vhost=__defaultVhost__&autostart=true&server=192.168.1.170&app=live&stream=livestream&port=1935
[srs-player-19350]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?vhost=__defaultVhost__&autostart=true&server=192.168.1.170&app=live&stream=livestream&port=19350
[srs-player-ff]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?vhost=__defaultVhost__&autostart=true&server=192.168.1.170&app=live&stream=livestream_ff
[jwplayer]: http://ossrs.net/srs.release/trunk/research/players/srs_player.html?app=live&stream=livestream.m3u8&server=192.168.1.170&port=8080&autostart=true&vhost=192.168.1.170&schema=http&hls_autostart=true&hls_port=8080
