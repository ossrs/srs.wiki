**[HOME](Home) > [EN](#)**

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v3_EN_Home)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/wechat-badge.png)](Contact#wechat)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/bbs2.png)](http://bbs.ossrs.net)

## SRS Overview

SRS/3.0 [Leo](https://github.com/ossrs/srs/wiki/Product#release30) is a simple, high efficiency and realtime video server, supports RTMP/WebRTC/HLS/HTTP-FLV/SRT.

## Getting Started

Get SRS source, recommend [CentOS7](v3_EN_Build):

```
git clone -b 3.0release https://github.com/ossrs/srs.git
```

Build SRS in `srs/trunk`:

```
cd srs/trunk
./configure
make
```

Run SRS server:

```
./objs/srs -c conf/srs.conf
```

Check SRS by [http://localhost:8080/](http://localhost:8080/) or:

```
# Check the process status
./etc/init.d/srs status

# Check the SRS logs
tail -f ./objs/srs.log
```

Publish stream by [FFmpeg](https://ffmpeg.org/download.html) or [OBS](https://obsproject.com/download) :

```
ffmpeg -re -i ./doc/source.flv -c copy -f flv -y rtmp://localhost/live/livestream
```

Play stream by:

* RTMP (by [VLC](https://www.videolan.org/)): rtmp://localhost/live/livestream
* H5(HTTP-FLV): [http://localhost:8080/live/livestream.flv](http://localhost:8080/players/srs_player.html?autostart=true&stream=livestream.flv&port=8080&schema=http)
* H5(HLS): [http://localhost:8080/live/livestream.m3u8](http://localhost:8080/players/srs_player.html?autostart=true&stream=livestream.m3u8&port=8080&schema=http)

Please read more information about SRS.

## Docker

Run SRS docker, the available images is [here](https://hub.docker.com/r/ossrs/srs/tags) :

```bash
docker run --rm -it -p 1935:1935 -p 1985:1985 -p 8080:8080 \
    ossrs/srs:3 ./objs/srs -c conf/srs.conf
```

Please read more information about SRS.

## Effective SRS

SRS is industrial-strength live streaming cluster, for the best conceptual integrity and the simplest implementation.
SRS provides variety of inputs, for example, [Push RTMP to SRS](v3_EN_SampleRTMP ), [Push RTSP/UDP/FLV to SRS](v3_EN_Streamer),
[Pull Stream to SRS](v3_EN_Ingest). SRS can transform the RTMP to other protocols or deliveries, for example,
[RTMP Transcode](v3_EN_SampleFFMPEG), [Snapshot]( v3_EN_Snapshot), [Forward to Other Servers](v3_EN_SampleForward),
[Transmux to HTTP-FLV](v3_EN_SampleHttpFlv), [Transmux to HLS](v3_EN_SampleHLS), [Transmux to HDS](v3_EN_DeliveryHDS),
[Transmux to DASH](v3_EN_SampleDASH),
[DVR to FLV/MP4](v3_EN_DVR). SRS canbe used in CDN for large stream clusters, for example, [RTMP Cluster](v3_EN_SampleRTMPCluster)、
[OriginCluster](v3_EN_OriginCluster), [VHOST](v3_EN_RtmpUrlVhost), [Reload](v3_EN_Reload),
[HTTP-FLV Cluster](v3_EN_SampleHttpFlvCluster). Futhermore, SRS provides apis, for example,
[HTTP Callback](v3_EN_HTTPCallback), [Security](v3_EN_Security), [HTTP API](v3_EN_HTTPApi),
[RTMP Bandwidth Test](v3_EN_BandwidthTestTool). There're lots of [Applications](v3_EN_Sample)
in both CDN and origin servers.

![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/srs-arch3-0.png)

> Note: Please read https://www.processon.com/view/link/5e3f5581e4b0a3daae80ecef for details.

<a name="user-guides"></a>

***User Guides:***

* [Quick Start][qstart]: A quick introduction of SRS, please start here.
* [Milestones](v3_EN_Product): The milestone and product design。
* [Why SRS](v3_EN_Product): Why you should choose SRS? What's the roadmap?
* [GIT Mirrors][mirrors]: The GIT mirrors of SRS to get SRS faster.
* [Main Features][features]: The features list of SRS. Some features is introduced from specified version; while some features are experiment.
* [Releases][releases]: The released versions of SRS.
* [Docs](v3_EN_Docs): The detail tech docs of SRS.

<a name="deployment-guides"></a>

***Deployment Guides:***

We illustrate and explain how to deploy SRS for typical use scenarios.

* [Delivery RTMP](v3_EN_SampleRTMP): How to delivery RTMP using SRS.
* [Delivery HLS](v3_EN_SampleHLS): How to delivery RTMP and HLS using SRS.
* [Delivery HTTP FLV](v3_EN_SampleHttpFlv): How to remux RTMP to HTTP FLV stream.
* [Delivery HDS](v3_EN_DeliveryHDS): How to delivery HDS using SRS.
* [Delivery DASH](v3_EN_SampleDASH): How to delivery DASH using SRS.
* [Transcode](v3_EN_SampleFFMPEG): How to transcode the RTMP stream.
* [Snapshot]( v3_EN_Snapshot): How to snapshot thumbnail of RTMP stream.
* [Forward](v3_EN_SampleForward): How to forward RTMP to other servers.
* [Low latency](v3_EN_SampleRealtime): How to deploy the low latency SRS.
* [Ingest](v3_EN_SampleIngest): How to ingest other streams to SRS.
* [HTTP Server](v3_EN_SampleHTTP): How to deploy SRS as HTTP server.
* [SRS DEMO](v3_EN_SampleDemo): How to deploy the demo of SRS.
* [Projects](v3_EN_Sample): Who are using SRS.
* [Setup](v3_EN_Setup): How to setup SRS.

<a name="cluster-guides"></a>

***Cluster Guides:***

The examples here are aimed for deploying and maintaining origin/edge cluster.

* [Origin Cluster](v3_EN_OriginCluster): Origin Cluster for huge streams or fault tolerance.
* [Edge Cluster: RTMP](v3_EN_SampleRTMPCluster): Edge Cluster for RTMP streaming.
* [Edge Cluster: FLV](v3_EN_SampleHttpFlvCluster): Edge Cluster for HTTP-FLV streaming.
* [VHOST](v3_EN_RtmpUrlVhost): Support multiple customers in the same cluster by vhost.
* [Reload](v3_EN_Reload): Apply changed config by reload.
* [Tracable Log](v3_EN_SrsLog): Debug and trace user in cluster log.
* [Log Rotate](v3_EN_LogRotate): How to rotate the log.

<a name="integration-guides"></a>

***Integration Guides:***

* [Linux Service](v3_EN_LinuxService): Start or stop SRS as service.
* [HTTP Callback](v3_EN_HTTPCallback): Use HTTP callback to hook the events of SRS.
* [HTTP API](v3_EN_HTTPApi): Get system data from HTTP API of SRS.
* [RTMP Bandwidth](v3_EN_BandwidthTestTool): Use bandwidth api to test the available bandwidth for SRS.
* [Special Control](v3_EN_SpecialControl): Some special control config for expert.

<a name="migrate-from-nginx-rtmp"></a>

***Migrate From NGINX-RTMP:***

If you are a user of nginx-rtmp, there is a tendency to use SRS as nginx-rtmp that you already know.
Be aware of this bias and try to avoid it.

* [NG EXEC](v3_EN_NgExec): Fork/Exec external program when got some event.

<a name="benchmarks"></a>

***Benchmarks:***

* [Compare][compare]: The comparation of SRS to other servers.
* [Performance][performance]: The performance benchmark.

<a name="join-us"></a>

***Join Us:***

* [How to file a issue to SRS?](v3_EN_HowToAskQuestion)
* [File Issue][issue]: File an issue.
* [Contact](v3_EN_Contact): Contact us by DingTalk or Wechat.

<a name="client-sdk-guide"></a>

***Develop Guide***

* [SRS Code Analysis](https://github.com/xialixin/srs_code_note/blob/master/doc/srs_note.md), code and arch.
* [SRS Librtmp](v3_EN_SrsLibrtmp): Exported librtmp library by SRS, can be used to push or pull stream over RTMP, and it's C++ code to compile for Android or iOS.
* [Third-party Client SDK](v3_EN_ClientSDK): For mobile platform, such as Android and iOS, there are some client SDKs to publish or play live stream.

## Questions or need help?

For any help, [contact us](v3_EN_Contact).

Winlin 2015.7

[st]: https://github.com/ossrs/state-threads
[website]: http://ossrs.net

[sharp]: https://github.com/ossrs/go-sharp
[dolphin]: https://github.com/ossrs/srs-dolphin
[oryx]: https://github.com/ossrs/go-oryx

[qstart]: https://github.com/ossrs/srs/tree/3.0release#usage
[mirrors]: https://github.com/ossrs/srs/tree/3.0release#mirrors
[features]: https://github.com/ossrs/srs/tree/3.0release#features
[releases]: https://github.com/ossrs/srs/tree/3.0release#releases

[donation]: http://www.ossrs.net/srs.release/donation/index.html
[issue]: https://github.com/ossrs/srs/issues/new

[compare]: https://github.com/ossrs/srs/tree/3.0release#compare
[performance]: https://github.com/ossrs/srs/tree/3.0release#performance
