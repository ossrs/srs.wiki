**[HOME](Home) > [EN](v3_EN_Home) > [Setup](#)**

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v3_EN_Setup)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/wechat-badge4.svg)](Contact#wechat)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/srs-faq.svg)](https://github.com/ossrs/srs/issues/2716)

The following guide you to basic feature of SRS:

1. [The demo stream of ossrs.net](v3_EN_LiveShow)
1. [Run the demo of SRS](v3_EN_SampleDemo)
1. [Delivery RTMP stream](v3_EN_SampleRTMP)
1. [Delivery RTMP stream cluster](v3_EN_SampleRTMPCluster)
1. [Delivery HTTP FLV live streaming](v3_EN_SampleHttpFlv)
1. [Delivery HTTP FLV live streaming cluster](v3_EN_SampleHttpFlvCluster)
1. [Delivery RTMP+HLS](v3_EN_SampleHLS)
1. [Transcode and delivery HLS stream](v3_EN_SampleTranscode2HLS)
1. [Use FFMPEG to transcode stream](v3_EN_SampleFFMPEG)
1. [Use Ingest to pull stream to SRS](v3_EN_SampleIngest)
1. [Forward stream to other servers](v3_EN_SampleForward)
1. [The realtime low latency SRS](v3_EN_SampleRealtime)
1. [Run SRS on ARM](v3_EN_SampleARM)
1. [Use the embedded HTTP server of SRS](v3_EN_SampleHTTP)

What's the product, roadmap, contact and performance benchmark of SRS? What about the performance on Raspberrypi? Read [Contact](v3_EN_Contact)、[Product](v3_EN_Product)、[Compare](v3_EN_Compare)、[Features](v3_EN_Features)、[Performance](v3_EN_Performance)、[RaspberrypiPerf](v3_EN_RaspberryPi)

How to build, enable or disable feature? Build on ARM? Cross build on ubuntu? Use multiple core to make? How to build FFMPEG and nginx? How to package, run and run as service? What's the format of log? What about the http api? Read [Build](v3_EN_Build)、[Service](v3_EN_LinuxService)、[Log](v3_EN_SrsLog)、[HttpApi](v3_EN_HTTPApi)

What is the vhost, app and stream? What about gop? How to config in low latency mode? What is the RTMP complex handshake? Read [RTMP URL](v3_EN_RtmpUrlVhost)、[Realtime](v3_EN_LowLatency)、[Handshake](v3_EN_RTMPHandshake)

Use RTMP or HLS? Or HDS? What about HTTP-FLV stream? What is the difference between RTMP and HTTP-FLV? Read [RTMP](v3_EN_DeliveryRTMP)、[HLS](v3_EN_DeliveryHLS)、[RTMP PK HLS](v3_EN_RTMP.PK.HTTP)、[HDS](v3_EN_DeliveryHDS)、[HTTP Stream](v3_EN_DeliveryHttpStream)

How to build RTMP cluster? Why use edge, not the forward? How to enable ATC for fault backup? What is HSTRS? How to support merge fetch from origin for HTTP-FLV edge server? Read [Forward](v3_EN_Forward)、[Edge](v3_EN_Edge)、[HTTP Stream](v3_EN_DeliveryHttpStream)、[ATC](v3_EN_RTMP-ATC)

What is the architecture of SRS? How to set http callback? How does SRS correct the timestamp? Why timestamp should monotonically increase for RTMP? How to config SRS to report to your system? Read [Arch](v3_EN_Architecture)、[Callback](v3_EN_HTTPCallback)、[Script](v3_EN_ServerSideScript)、[Jitter](v3_EN_TimeJitter)、[Heartbeat](v3_EN_Heartbeat)

What is the IDE supported by SRS? How to use git? How to switch to develop branch? What about other release branch? How to create pull request, or sync with SRS? How to analysis the performance bottleneck? Read [IDE](v3_EN_IDE)、[Git](v3_EN_Git)、[Perf](v3_EN_Performance)、[GProf](v3_EN_GPROF)、[GPerf](v3_EN_GPERF)

How to support authentication? How to config referee antisuck? How to support RTMP auth token traverse? Read [Callback](v3_EN_HTTPCallback)、[DRM](v3_EN_DRM)

How to DVR? What is the segment plan and session plan? How to custom the path of DVR? How to config http callback of dvd? Read [DVR](v3_EN_DVR)

How to analysis the log of SRS? How to reload config? How to check the bandwidth of client? How to get the server ip on client? How to get the id of client on server? Read [Reload](v3_EN_Reload)、[Log](v3_EN_SrsLog)、[SrsLibrtmp](v3_EN_SrsLibrtmp)、[Bandwidth](v3_EN_BandwidthTestTool)

Need more help? [Contact](v3_EN_Contact) with us by qq, weixin or email, please read [HowToAskQuestion](v3_EN_HowToAskQuestion) first.

Winlin 2015.3
