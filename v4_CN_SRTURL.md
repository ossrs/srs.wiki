**[HOME](Home) > [CN](v4_CN_Home) > [SRT](v4_CN_SRTWiki) > [SRT URL](#)**

# SRT直播地址格式简介

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v4_CN_SRTURL)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/wechat-badge4.svg)](Contact#wechat)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/srs-faq.svg)](https://github.com/ossrs/srs/issues/2716)

> Note: 如果觉得Github的Wiki访问太慢，可以访问 [Gitee](https://gitee.com/ossrs/srs/wikis/v4_CN_SRTURL) 镜像。

介绍srt在live模式下如何构造推/拉流地址。<br/>
了解更多的srt，请访问[srt wiki](v4_CN_SRTWiki)。
## rtmp常规地址格式
rtmp地址格式简介
* 常规rtmp格式(无vhost) <br/>
rtmp://hostip:port/appname/streamname <br/>
例子: rtmp://10.111.1.100:1935/live/livestream <br/>
上面例子中appname="live", streamname="livestream" <br/>
* 复杂rtmp格式(有vhost) <br/>
rtmp://hostip:port/vhost/appname/streamname <br/>
例子: rtmp://10.111.1.100:1935/srs.com.cn/live/livestream <br/>
上面例子中vhost="srs.com.cn", appname="live", streamname="livestream" <br/>
<br/>
rtmp如何确认对rtmp url是推流还是拉流：<br/>

* publish <br/>
rtmp协议中publish消息表示是对该url进行推流 <br/>
* play <br/>
rtmp协议中publish消息表示是对该url进行拉流
<br/>

## srt直播地址格式
因为srt是四层传输协议，所以无法确定对某个srt url操作是推流还是拉流。
<br/>
在srt官网中有对推/拉流的推荐：[AccessControl.md](https://github.com/Haivision/srt/blob/master/docs/features/access-control.md) <br/>
关键方法是通过streamid参数来明确url的作用，strreamid的格式符合YAML格式。<br/>

### srt常规地址(无vhost)
srt url举例：
* 推流地址: srt://127.0.0.1:10080?streamid=#!::h=live/livestream,m=publish <br/>
* 拉流地址: srt://127.0.0.1:10080?streamid=#!::h=live/livestream,m=request <br/>
<br/>
其中：<br/>
1) #!:: <br/>
#!::为开始，符合yaml格式标准 <br/>
2) h <br/>
映射到rtmp地址中的appname/streamname；<br/>
3) m <br/>
publish表示推流。<br/>
request表示拉流。<br/>
<br/>
上面srt对应的rtmp拉流地址为：rtmp://127.0.0.1/live/livestream

### srt复杂地址(有vhost)
srt url举例：
* 推流地址: srt://127.0.0.1:10080?streamid=#!::h=srs.srt.com.cn/live/livestream,m=publish <br/>
* 拉流地址: srt://127.0.0.1:10080?streamid=#!::h=srs.srt.com.cn/live/livestream,m=request <br/>
<br/>
其中：<br/>
1) #!:: <br/>
#!::为开始，符合yaml格式标准 <br/>
2) h <br/>
映射到rtmp地址中的vhost/appname/streamname；<br/>
3) m <br/>
publish表示推流。<br/>
request表示拉流。<br/>
<br/>
上面srt对应的rtmp拉流地址为：rtmp://127.0.0.1/srs.srt.com.cn/live/livestream <br/>
或rtmp://127.0.0.1/live/livestream?vhost=srs.srt.com.cn。

Runner365 2020.02
