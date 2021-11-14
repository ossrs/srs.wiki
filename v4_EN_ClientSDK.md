**[HOME](Home) > [EN](v4_EN_Home) > [Client SDK](#)**


![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v4_EN_ClientSDK)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/wechat-badge4.svg)](Contact#wechat)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/srs-faq.svg)](https://github.com/ossrs/srs/issues/2716)
The workflow of live streaming:

```
+---------+      +-----------------+       +---------+
| Encoder +-->---+ SRS/CDN Network +--->---+ Player  |
+---------+      +-----------------+       +---------+
```

## EXOPlayer

The [EXOPlayer](https://github.com/google/ExoPlayer) is a Android player which support HTTP-FLV and HLS.

## IJKPlayer

[ijkplayer](https://github.com/Bilibili/ijkplayer) is a player from [bilibili](http://www.bilibili.com/), for both Android and iOS.

## FFmpeg

[FFmpeg](https://ffmpeg.org) is a complete, cross-platform solution to record, convert and stream audio and video.

## LIBRTMP

The [LIBRTMP](https://github.com/ossrs/librtmp) or [SRS-LIBRTMP](https://github.com/ossrs/srs-librtmp) only provides transport over RTMP.

## WebRTC

[WebRTC](https://webrtc.org/) is Real-time communication for the web.

## PC

<a name="obs"></a>

Although the number of PC users are smaller, there are still some use scenarios for [OBS](https://obsproject.com).

> Remark: For publishing by OBS, the **Stream Key** should be filled by stream name.

![OBS](./images/obs.png)

![OBS](./images/obs02.png)

Winlin 2017.4
