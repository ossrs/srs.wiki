**[HOME](Home) > [CN](v3_EN_Home) > [Client SDK](#)**

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v3_EN_CommercialSDK)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/wechat-badge4.svg)](Contact#wechat)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/srs-faq.svg)](https://github.com/ossrs/srs/issues/2716)

For open-source client SDK, read [wiki](v3_EN_ClientSDK).

### KSVC

[KSVC(Kingsoft Video Cloud)](https://github.com/ksvc) is mobile SDK of [ksyun](https://www.ksyun.com/).

The basic features of encoder:

|Android|iOS|Codec|Transport|Hardware<br/>Encoder|Software<br/>Encoder|Lowlatency|
|---|---|---|---|---|---|---|
|YES|YES|H.264+AAC<br/>H.265|RTMP|YES|YES|NO|

The advanced features of encoder:

|美颜|横竖屏|摄像头<br/>切换|对焦|动态码率|水印|贴纸|
|---|---|---|---|---|---|---|
|YES|YES|YES|YES|YES|YES|YES|

Other features of encoder:

* 美声。
* 背景音乐。
* 混音。

> H.265是单独的项目，参考[ks265codec](https://github.com/ksvc/ks265codec)。

> The latency is only refined in encoder [KSYLive_Android](https://github.com/ksvc/KSYLive_Android).

The basic features of player:

|Android|iOS|Codec|Transport|Lowlatency|
|---|---|---|---|---|
|YES|YES|H.264+AAC|RTMP/FLV/HLS|YES|

The advanced features of player:

|秒开|硬件<br/>解码|软件<br/>解码|音量|缩放|截图|旋转|HTTPS|弱网<br/>丢帧|
|---|---|---|---|---|---|---|---|---|
|YES|YES|YES|YES|YES|YES|YES|NO|NO|

Other features of player:

* H.265
* 反交错

All SDKs are listed bellow:

* iOS encoder: [KSYLive_iOS](https://github.com/ksvc/KSYLive_iOS)
* Android encoder: [KSYStreamer_Android](https://github.com/ksvc/KSYStreamer_Android)
* Android encoder and player: [KSYLive_Android](https://github.com/ksvc/KSYLive_Android)
* Android player: [KSYMediaPlayer_Android](https://github.com/ksvc/KSYMediaPlayer_Android)
* iOS player: [KSYMediaPlayer_iOS](https://github.com/ksvc/KSYMediaPlayer_iOS)

### PILI

[PILI engineering](https://github.com/pili-engineering) is mobile SDK of [qiniu](https://developer.qiniu.com/pili/sdk/1216/ios-push-flow-the-sdk).

The basic features of encoder:

|Android|iOS|Codec|Transport|Hardware<br/>Encoder|Software<br/>Encoder|Lowlatency|
|---|---|---|---|---|---|---|
|YES|YES|H.264+AAC|RTMP|YES|YES|NO|

The advanced features of encoder:

|美颜|横竖屏|摄像头<br/>切换|对焦|动态码率|水印|贴纸|
|---|---|---|---|---|---|---|
|YES|YES|YES|YES|YES|NO|NO|

The basic features of player:

|Android|iOS|Codec|Transport|Lowlatency|
|---|---|---|---|---|
|YES|YES|H.264+AAC|RTMP/FLV/HLS|NO|

The advanced features of player:

|秒开|硬件<br/>解码|软件<br/>解码|音量|缩放|截图|旋转|HTTPS|弱网<br/>丢帧|
|---|---|---|---|---|---|---|---|---|
|YES|YES|YES|YES|YES|YES|YES|YES|NO|

All SDKs are listed bellow:

* Android encoder: [PLDroidMediaStreaming](https://github.com/pili-engineering/PLDroidMediaStreaming)
* iOS encoder: [PLCameraStreamingKit](https://github.com/pili-engineering/PLMediaStreamingKit)
* Android player: [PLDroidPlayer](https://github.com/pili-engineering/PLDroidPlayer)
* iOS player: [PLPlayerKit](https://github.com/pili-engineering/PLPlayerKit)

### ALIYUN

[ALIYUN](https://www.aliyun.com/) provides encoder and player SDK, read [here](https://help.aliyun.com/document_detail/45270.html). Although SDK is not open-source, but it fine to publish/play stream to any server.

The basic features of encoder:

|Android|iOS|Codec|Transport|Hardware<br/>Encoder|Software<br/>Encoder|Lowlatency|
|---|---|---|---|---|---|---|
|YES|YES|H.264+AAC|RTMP|YES|NO|NO|

The advanced features of encoder:

|美颜|横竖屏|摄像头<br/>切换|对焦|动态码率|水印|贴纸|
|---|---|---|---|---|---|---|
|NO|NO|NO|NO|NO|NO|NO|

The basic features of player:

|Android|iOS|Codec|Transport|Lowlatency|
|---|---|---|---|---|
|YES|YES|H.264+AAC|RTMP/FLV/HLS|YES|

The advanced features of player:

|秒开|硬件<br/>解码|软件<br/>解码|音量|缩放|截图|旋转|HTTPS|弱网<br/>丢帧|
|---|---|---|---|---|---|---|---|---|
|YES|iOS|Android|NO|NO|NO|NO|YES|YES|

All SDKs are listed bellow:

* iOS player: [AlivcMediaPlayer](https://help.aliyun.com/document_detail/45284.html)
* Android player: [AlivcMediaPlayer](https://help.aliyun.com/document_detail/45285.html)
* iOS encoder: [SDK](https://help.aliyun.com/document_detail/45263.html)
* Android encoder: [SDK](https://help.aliyun.com/document_detail/45265.html)

Winlin 2017.04
