**[HOME](Home) > [CN(3.0)](v3_CN_Home) > [Client SDK](#)**

整个直播的业务架构是：

```
+---------+      +-----------------+       +---------+
| Encoder +-->---+ SRS/CDN Network +--->---+ Player  |
+---------+      +-----------------+       +---------+
```

客户端推流(Encoder)和播放器(Player)的架构一般是：

```
+-------------------------------------------+
|           Device(Out/In YUV/PCM)          |
+-------------------------------------------+
|   Codec(YUV/PCM to/from H.264/AAC stream) |
+-------------------------------------------+
|   Muxer(H.264/AAC to/from FLV/MP4/HLS)    |
+-------------------------------------------+
|          Transport(RTMP/HTTP/UDP)         |
+-------------------------------------------+
```

关于Codec，可以使用硬件编码器或者软件编码器。硬件编码器指移动端设备中专用的编码芯片；软件编码指用FFMPEG/LIBX264直接编码设备的YUV/PCM原始数据。硬件编码的效率高，库很小，但是可以控制的参数，以及出现问题后的解决周期很长。软件编码效率当然是低，但是方便控制每个参数，如果需要做特殊处理，比如降低编码延迟，可以选软件方案，另外，软件方案的适配性会更好。

## YASEA

[YASEA](https://github.com/begeekmyfriend/yasea)是[SRS-SEA](https://github.com/ossrs/srs-sea)的超级升级版。YASEA是一个可商用的版本，关注的人也非常多，无比强大，有RTMP推流和美颜。SRS-SEA只是一个原型，想了解Android推流可以看这个代码。

编码器特性：

|Android|iOS|Codec|Transport|Hardware<br/>Encoder|Software<br/>Encoder|Lowlatency|
|---|---|---|---|---|---|---|
|YES|NO|H.264+AAC|RTMP/FLV|YES|YES|NO|

编码器高级特性：

|美颜|横竖屏|摄像头<br/>切换|对焦|动态码率|水印|贴纸|
|---|---|---|---|---|---|---|
|YES|NO|NO|NO|NO|NO|NO|

编码器其他特性：

* 回声抑制。

> 版本要求：Android SDK level 16+, Android 4.1, the JELLY_BEAN

SDK链接：

* Android Encoder: [YASEA](https://github.com/begeekmyfriend/yasea)

## EXOPlayer

[EXOPlayer](https://github.com/google/ExoPlayer)是基于Android新的播放器框架的新播放器，支持众多的协议，包括HTTP-FLV和HLS。虽然不支持RTMP，但是支持FLV，因此延迟可以比HLS低很多。

播放器特性：

|Android|iOS|Codec|Transport|Lowlatency|
|---|---|---|---|---|
|YES|NO|H.264+AAC|FLV/HLS|YES|

YASEA可以和EXOPlayer配合，实现Android上的推流和播放，基于RTMP/FLV的方案，是3秒左右直播的一个可选方案。

## LFLiveKit

[LFLiveKit](https://github.com/LaiFengiOS/LFLiveKit)是[来疯](http://www.laifeng.com/)开源的一个iOS推流端。

> 备注：[lf.swift](https://github.com/shogo4405/lf.swift)是一个iOS推流的库，也比较活跃，不过还没有LFLiveKit这么成熟。

## IJKPlayer

[ijkplayer](https://github.com/Bilibili/ijkplayer)是[B站](http://www.bilibili.com/)出的一个播放器，基于FFMPEG软件解码，可以在Android和iOS上用。

## LIBRTMP

[LIBRTMP](https://github.com/ossrs/librtmp)或者[SRS-LIBRTMP](https://github.com/ossrs/srs-librtmp)，只是提供了Transport(RTMP)的功能，用于只需要做传输的场景，比如一些安防摄像头厂商，Transport之前是用RTSP/RTP做的，如果需要接入互联网，将流送到CDN给PC和移动端观看，直接使用H5或者Flash，不需要装插件时，可以用librtmp将已经编码的流MUX成FLV（RTMP传输实际上用的是FLV格式），然后通过librtmp发送出去。

[SRS-LIBRTMP](https://github.com/ossrs/srs-librtmp)是SRS导出的库，为何要导出这个库呢？参考[WIKI](v3_CN_SrsLibrtmp)。

## PC

PC端已经日落西山了啊，一年不如一年，被移动端给闹的啊。

不过对于有些应用场景，还是会用PC端推流，当然是用[OBS](https://github.com/jp9000/OBS)或者[OBS Studio](https://github.com/jp9000/obs-studio)。

PC的播放器，要么是Flash(RTMP, FLV, HLS)，要么是MSE(H5, DASH, videojs, FLV)。

## Low Latency

对于低延迟直播，下面的场景是验证过的，可以在1s左右：

```
+-----------------+         +-------+         +-----------+
| OBS/FMLE/FFMPEG +---->----+  SRS  +----->---+   Flash   +
+-----------------+         +-------+         +-----------+
```

当两端改成Android/iOS后，竟然没有一个SDK或者端考虑了如何支持低延迟，延迟他妈的全部都不考虑了，艹。

## NOT Open Source Version

下面的是一些商业版本的SDK，有些是提供链接库，有些是部分开源。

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

Winlin 2017.4