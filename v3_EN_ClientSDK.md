**[HOME](Home) > [EN](v3_EN_Home) > [Client SDK](#)**


![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v3_EN_ClientSDK)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/wechat-badge.png)](Contact#wechat)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/bbs2.png)](http://bbs.ossrs.net)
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

## EXOPlayer

The [EXOPlayer](https://github.com/google/ExoPlayer) is a Android player which support HTTP-FLV and HLS.

The basic features of player:

|Android|iOS|Codec|Transport|Lowlatency|
|---|---|---|---|---|
|YES|NO|H.264+AAC|FLV/HLS|YES|

Using encoder YASEA and player EXOPlayer, we can make a Android solution for live streaming around 3s latency.

## IJKPlayer

[ijkplayer](https://github.com/Bilibili/ijkplayer) is a player from [bilibili](http://www.bilibili.com/), for both Android and iOS.

## FFmpeg

[FFmpeg](https://ffmpeg.org) is a complete, cross-platform solution to record, convert and stream audio and video.

## LIBRTMP

The [LIBRTMP](https://github.com/ossrs/librtmp) or [SRS-LIBRTMP](https://github.com/ossrs/srs-librtmp) only provides transport over RTMP.

The [SRS-LIBRTMP](https://github.com/ossrs/srs-librtmp) is exported by SRS, please read [WIKI](v3_EN_SrsLibrtmp)。

## LFLiveKit

[LFLiveKit](https://github.com/LaiFengiOS/LFLiveKit) is a encoder for iOS from [LaiFeng](http://www.laifeng.com/).

> Remark: The [lf.swift](https://github.com/shogo4405/lf.swift) project is a iOS library, but seems not popular as LFLiveKit.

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

## PC

<a name="obs"></a>

Although the number of PC users are smaller, there are still some use scenarios for [OBS](https://github.com/jp9000/OBS) or [OBS Studio](https://github.com/jp9000/obs-studio).

> Remark: For publishing by OBS, the **Stream Key** should be filled by stream name.

![OBS](./images/obs.png)

![OBS](./images/obs02.png)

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

The bellow are some project, they are not open-source, but provide libraries or partial-open-source. Please read [wiki](v3_EN_CommercialSDK).

Winlin 2017.4
