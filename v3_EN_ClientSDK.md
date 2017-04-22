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

The [EXOPlayer](https://github.com/google/ExoPlayer) is a Android player which support HTTP-FLV and HLS.

The basic features of player:

|Android|iOS|Codec|Transport|Lowlatency|
|---|---|---|---|---|
|YES|NO|H.264+AAC|FLV/HLS|YES|

Using encoder YASEA and player EXOPlayer, we can make a Android solution for live streaming around 3s latency.

## LFLiveKit

[LFLiveKit](https://github.com/LaiFengiOS/LFLiveKit) is a encoder for iOS from [LaiFeng](http://www.laifeng.com/).

> Remark: The [lf.swift](https://github.com/shogo4405/lf.swift) project is a iOS library, but seems not popular as LFLiveKit.

## IJKPlayer

[ijkplayer](https://github.com/Bilibili/ijkplayer) is a player from [bilibili](http://www.bilibili.com/), for both Android and iOS.

## LIBRTMP

The [LIBRTMP](https://github.com/ossrs/librtmp) or [SRS-LIBRTMP](https://github.com/ossrs/srs-librtmp) only provides transport over RTMP.

The [SRS-LIBRTMP](https://github.com/ossrs/srs-librtmp) is exported by SRS, please read [WIKI](v3_EN_SrsLibrtmp)。

## PC

Although the number of PC users are smaller, there are still some use scenarios for [OBS](https://github.com/jp9000/OBS) or [OBS Studio](https://github.com/jp9000/obs-studio).

The players for PC platform, either Flash(RTMP, FLV, HLS) or MSE(H5, DASH, videojs, FLV).

## Low Latency

The low latency around 1s workflow is verified:

```
+-----------------+         +-------+         +-----------+
| OBS/FMLE/FFMPEG +---->----+  SRS  +----->---+   Flash   +
+-----------------+         +-------+         +-----------+
```

But when encoder and player replace by Android/iOS, none of SDK consider about the latency, what a fuck! 

## NOT Open Source Version

The bellow are some project, they are not open-source, but provide libraries or partial-open-source.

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

Winlin 2017.4
