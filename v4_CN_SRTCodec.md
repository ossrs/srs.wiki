**[HOME](Home) > [CN](v4_CN_Home) > [SRT](v4_CN_SRTWiki) > [SRT Media Codec](#)**

# SRT媒体编码支持格式

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v4_CN_SRTCodec)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/wechat-badge4.svg)](Contact#wechat)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/srs-faq.svg)](https://github.com/ossrs/srs/issues/2716)

> Note: 如果觉得Github的Wiki访问太慢，可以访问 [Gitee](https://gitee.com/ossrs/srs/wikis/v4_CN_SRTCodec) 镜像。

## 视频支持格式
当前支持:
* H264
* HEVC

### 支持HEVC特殊说明
srt协议传输媒体是mpegts。mpegts对hevc编码格式是支持封装，标准类型值为(streamtype)0x24，所以srt传输hevc编码的视频格式是天然支持的。<br/>
* 支持hevc srt推流<br/>
ffmpeg -re -i source.mp4 -c:v libx265 -c:a copy -f mpegts 'srt://127.0.0.1:10080?streamid=livestream'
* 支持hevc srt拉流<br/>
ffplay 'srt://127.0.0.1:10080?streamid=#!::h=live/livestream,m=request' <br/>

<br/>
但是因为rtmp协议本身对hevc编码格式的封装没有定义，所以当前是以国内众多cdn定义的类型值为准。<br/>

* h264 CodecID(协议定义): 7
* _**hevc CodecID(自定义): 12**_

## 音频支持格式
当前支持编码格式：
* AAC

支持采样率44100, 22050, 11025, 5512.

<br/>

Runner365 2020.02
