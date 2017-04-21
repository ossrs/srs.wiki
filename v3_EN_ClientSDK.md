**[HOME](Home) > [EN(3.0)](v3_EN_Home) > [Client SDK](#)**

The workflow of live streaming:

```
+---------+      +-----------------+       +---------+
| Encoder +-->---+ SRS/CDN Network +--->---+ Player  |
+---------+      +-----------------+       +---------+
```

The architecture of Encoder(publish/push stream) and Player(play/pull stream):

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

There are two different types of codec, one is hardware encoder, and the other is software encoder. Hardware encoder is inside the mobile device; while software encoder is FFMPEG/libx264. The performance of hardware encoder is high; while there
 are more available parameters expored in software encoder.

## KSVC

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

## PILI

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

## ALIYUN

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
|YES|NO|NO|NO|NO|NO|NO|YES|YES|

All SDKs are listed bellow:

* iOS player: [AlivcMediaPlayer](https://help.aliyun.com/document_detail/45284.html)
* Android player: [AlivcMediaPlayer](https://help.aliyun.com/document_detail/45285.html)
* iOS encoder: [SDK](https://help.aliyun.com/document_detail/45263.html)
* Android encoder: [SDK](https://help.aliyun.com/document_detail/45265.html)

## YASEA

[YASEA](https://github.com/begeekmyfriend/yasea) is advanced [SRS-SEA](https://github.com/ossrs/srs-sea). YASEA can be used in product, while SRS-SEA is only experimental.

The basic features of encoder:

|Android|iOS|Codec|Transport|Hardware<br/>Encoder|Software<br/>Encoder|Lowlatency|
|---|---|---|---|---|---|---|
|YES|NO|H.264+AAC|RTMP/FLV|YES|YES|NO|

The advanced features of encoder:

|美颜|横竖屏|摄像头<br/>切换|对焦|动态码率|水印|贴纸|
|---|---|---|---|---|---|---|
|YES|NO|NO|NO|NO|NO|NO|

Other features of encoder:

* 回声抑制。

> Requirement: Android SDK level 16+, Android 4.1, the JELLY_BEAN

All SDKs are listed bellow:

* Android Encoder: [YASEA](https://github.com/begeekmyfriend/yasea)

## EXOPlayer

[EXOPlayer](https://github.com/google/ExoPlayer)是基于Android新的播放器框架的新播放器，支持众多的协议，包括HTTP-FLV和HLS。虽然不支持RTMP，但是支持FLV，因此延迟可以比HLS低很多。

播放器特性：

|Android|iOS|Codec|Transport|Lowlatency|
|---|---|---|---|---|
|YES|NO|H.264+AAC|FLV/HLS|YES|

YASEA可以和EXOPlayer配合，实现Android上的推流和播放，基于RTMP/FLV的方案，是3秒左右直播的一个可选方案。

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

Winlin 2017.4
