**[HOME](Home) > [CN](v3_CN_Home) > [Client SDK](#)**

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v3_CN_CommercialSDK)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/wechat-badge4.svg)](Contact#wechat)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/srs-faq.svg)](https://github.com/ossrs/srs/issues/2716)

> Note: 如果觉得Github的Wiki访问太慢，可以访问 [Gitee](https://gitee.com/ossrs/srs/wikis/v3_CN_CommercialSDK) 镜像。

开源的客户端SDK，参考[WIKI](v3_CN_ClientSDK)。

### KSVC

[KSVC(Kingsoft Video Cloud)](https://github.com/ksvc)是[金山云](https://www.ksyun.com/)提供的移动端SDK。金山云在编解码方面动作比较多，支持了h.265。

编码器特性：

|Android|iOS|Codec|Transport|Hardware<br/>Encoder|Software<br/>Encoder|Lowlatency|
|---|---|---|---|---|---|---|
|YES|YES|H.264+AAC<br/>H.265|RTMP|YES|YES|NO|

编码器高级特性：

|美颜|横竖屏|摄像头<br/>切换|对焦|动态码率|水印|贴纸|
|---|---|---|---|---|---|---|
|YES|YES|YES|YES|YES|YES|YES|

编码器其他特性：

* 美声。
* 背景音乐。
* 混音。

> H.265是单独的项目，参考[ks265codec](https://github.com/ksvc/ks265codec)。

> 推流低延迟优化，只在[KSYLive_Android](https://github.com/ksvc/KSYLive_Android)中做了。

播放器特性：

|Android|iOS|Codec|Transport|Lowlatency|
|---|---|---|---|---|
|YES|YES|H.264+AAC|RTMP/FLV/HLS|YES|

播放器高级特性：

|秒开|硬件<br/>解码|软件<br/>解码|音量|缩放|截图|旋转|HTTPS|弱网<br/>丢帧|
|---|---|---|---|---|---|---|---|---|
|YES|YES|YES|YES|YES|YES|YES|NO|NO|

播放器其他特性：

* H.265
* 反交错

SDK链接：

* iOS encoder: [KSYLive_iOS](https://github.com/ksvc/KSYLive_iOS)
* Android encoder: [KSYStreamer_Android](https://github.com/ksvc/KSYStreamer_Android)
* Android encoder and player: [KSYLive_Android](https://github.com/ksvc/KSYLive_Android)
* Android player: [KSYMediaPlayer_Android](https://github.com/ksvc/KSYMediaPlayer_Android)
* iOS player: [KSYMediaPlayer_iOS](https://github.com/ksvc/KSYMediaPlayer_iOS)

### PILI

[PILI engineering](https://github.com/pili-engineering)是[七牛云](https://developer.qiniu.com/pili/sdk/1216/ios-push-flow-the-sdk)提供的移动端SDK。七牛云是国内最早提供整套SDK的厂家，目前也支持向非七牛云推流和播放。

编码器特性：

|Android|iOS|Codec|Transport|Hardware<br/>Encoder|Software<br/>Encoder|Lowlatency|
|---|---|---|---|---|---|---|
|YES|YES|H.264+AAC|RTMP|YES|YES|NO|

编码器高级特性：

|美颜|横竖屏|摄像头<br/>切换|对焦|动态码率|水印|贴纸|
|---|---|---|---|---|---|---|
|YES|YES|YES|YES|YES|NO|NO|

播放器特性：

|Android|iOS|Codec|Transport|Lowlatency|
|---|---|---|---|---|
|YES|YES|H.264+AAC|RTMP/FLV/HLS|NO|

播放器高级特性：

|秒开|硬件<br/>解码|软件<br/>解码|音量|缩放|截图|旋转|HTTPS|弱网<br/>丢帧|
|---|---|---|---|---|---|---|---|---|
|YES|YES|YES|YES|YES|YES|YES|YES|NO|

SDK链接：

* Android encoder: [PLDroidMediaStreaming](https://github.com/pili-engineering/PLDroidMediaStreaming)
* iOS encoder: [PLCameraStreamingKit](https://github.com/pili-engineering/PLMediaStreamingKit)
* Android player: [PLDroidPlayer](https://github.com/pili-engineering/PLDroidPlayer)
* iOS player: [PLPlayerKit](https://github.com/pili-engineering/PLPlayerKit)

### ALIYUN

[阿里云](https://www.aliyun.com/)提供了推流和播放的SDK，[下载地址和文档](https://help.aliyun.com/document_detail/45270.html)。SDK是zip格式，目前没有开放源码，但是可以向其他CDN推流。

编码器特性：

|Android|iOS|Codec|Transport|Hardware<br/>Encoder|Software<br/>Encoder|Lowlatency|
|---|---|---|---|---|---|---|
|YES|YES|H.264+AAC|RTMP|YES|NO|NO|

编码器高级特性：

|美颜|横竖屏|摄像头<br/>切换|对焦|动态码率|水印|贴纸|
|---|---|---|---|---|---|---|
|NO|NO|NO|NO|NO|NO|NO|

播放器特性：

|Android|iOS|Codec|Transport|Lowlatency|
|---|---|---|---|---|
|YES|YES|H.264+AAC|RTMP/FLV/HLS|YES|

播放器高级特性：

|秒开|硬件<br/>解码|软件<br/>解码|音量|缩放|截图|旋转|HTTPS|弱网<br/>丢帧|
|---|---|---|---|---|---|---|---|---|
|YES|iOS|Android|NO|NO|NO|NO|YES|YES|

SDK链接：

* iOS player: [AlivcMediaPlayer](https://help.aliyun.com/document_detail/45284.html)
* Android player: [AlivcMediaPlayer](https://help.aliyun.com/document_detail/45285.html)
* iOS encoder: [SDK](https://help.aliyun.com/document_detail/45263.html)
* Android encoder: [SDK](https://help.aliyun.com/document_detail/45265.html)

Winlin 2017.04
