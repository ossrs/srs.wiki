**[HOME](Home) > [EN](#)**

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v4_EN_Home)
[![](https://ossrs.net/wiki/images/wechat-badge4.svg)](Contact#wechat)
[![](https://ossrs.net/wiki/images/srs-faq.svg)](https://github.com/ossrs/srs/issues/2716)

> Remark: SRS4 is developing and not stable.

## SRS Overview

SRS is a simple, high efficiency and realtime video server, supports RTMP/WebRTC/HLS/HTTP-FLV/SRT.

[![](https://mermaid.ink/img/pako:eNqNkkFP4zAQhf-K5TPBHOBSEBIkrXIItIqrckg4uPEktZTY1dgpWyH--9ppKsIuSMzBivXeG3_25J1WRgKd0bo1b9VOoCNZfltq4sv22wbFfkfQVcULbPN1TOJWgXb29eQIJRVC5ZTRn8FQ6U0R79B0wBbeUJs_d1tk92wuG2Bc1AIVAVe9ThLPwqkDFGrJ2YOWaJQ8q6DlP0RtcGZ-IdwhiE7p5vdooMOdsVgsuj00bPnIyQBH5ifBTqn2rTh6b3rDNlnM6jrsR_tqkOzPlAZVo3TBc06uL6_I8gB4UPA2xrmHboE8-yPJt9DrxwmHRfvZaOh7buObAv4PgZZE0WlqURSFGd5OlXz9tGI8XwdtfJAveppxtsg2bOK7Hx_jiy9uTS-5MygaGIBCMHngKUsT_lNoYxLCj9ZBN0SSTU7CWU-r62mCXtAOsBNK-v_zPeRL6nbQQUln_lNCLfrWlbTUH97a76VwMJfKs9BZLVoLF1T0zvCjrujMYQ9nU6KEH1A3uj7-Ah_g8P8)](https://mermaid.live/edit#pako:eNqNkkFP4zAQhf-K5TPBHOBSEBIkrXIItIqrckg4uPEktZTY1dgpWyH--9ppKsIuSMzBivXeG3_25J1WRgKd0bo1b9VOoCNZfltq4sv22wbFfkfQVcULbPN1TOJWgXb29eQIJRVC5ZTRn8FQ6U0R79B0wBbeUJs_d1tk92wuG2Bc1AIVAVe9ThLPwqkDFGrJ2YOWaJQ8q6DlP0RtcGZ-IdwhiE7p5vdooMOdsVgsuj00bPnIyQBH5ifBTqn2rTh6b3rDNlnM6jrsR_tqkOzPlAZVo3TBc06uL6_I8gB4UPA2xrmHboE8-yPJt9DrxwmHRfvZaOh7buObAv4PgZZE0WlqURSFGd5OlXz9tGI8XwdtfJAveppxtsg2bOK7Hx_jiy9uTS-5MygaGIBCMHngKUsT_lNoYxLCj9ZBN0SSTU7CWU-r62mCXtAOsBNK-v_zPeRL6nbQQUln_lNCLfrWlbTUH97a76VwMJfKs9BZLVoLF1T0zvCjrujMYQ9nU6KEH1A3uj7-Ah_g8P8)

> Note: The single node architecture for SRS, generally and major use scenario.

[![SRS Overview](https://ossrs.net/wiki/images/SRS-Overview-4.0.png)](https://ossrs.net/wiki/images/SRS-Overview-4.0.png)

> Note: See https://www.processon.com/view/link/619f29791efad425fd699fd2

<a name='getting-started'></a>
## Getting Started

To learn the basics of SRS, you may choose one of the following favorite methods.

<a name='build-from-source'></a>
## Build From Source

Get SRS source, recommend [CentOS7](v4_EN_Build):

```
git clone -b 4.0release https://gitee.com/ossrs/srs.git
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
tail -n 30 -f ./objs/srs.log
```

Publish stream by [FFmpeg](https://ffmpeg.org/download.html) or [OBS](https://obsproject.com/download) :

```bash
ffmpeg -re -i ./doc/source.flv -c copy -f flv rtmp://localhost/live/livestream
```

Or use docker of FFmpeg to publish, please replace the `192.168.1.10` by your IP:

```bash
docker run --rm ossrs/srs:encoder \
  ffmpeg -re -i ./doc/source.200kbps.768x320.flv -c copy -f flv rtmp://192.168.1.10/live/livestream
```

Play stream by:

* RTMP (by [VLC](https://www.videolan.org/)): rtmp://localhost/live/livestream
* H5(HTTP-FLV): [http://localhost:8080/live/livestream.flv](http://localhost:8080/players/srs_player.html?autostart=true&stream=livestream.flv&port=8080&schema=http)
* H5(HLS): [http://localhost:8080/live/livestream.m3u8](http://localhost:8080/players/srs_player.html?autostart=true&stream=livestream.m3u8&port=8080&schema=http)

Note that if convert RTMP to WebRTC, please use [`rtmp2rtc.conf`](https://github.com/ossrs/srs/issues/2728#rtmp2rtc-en-guide):

* H5(WebRTC): [webrtc://localhost/live/livestream](http://localhost:8080/players/rtc_player.html?autostart=true)

> Note: Recommend **[docker](v4_EN_Home#docker)**, or **[K8s](v4_EN_Home#k8s)**

> Note: Please set CANDIDATE if need to enable WebRTC, please read [CANDIDATE](https://github.com/ossrs/srs/wiki/v4_EN_WebRTC#config-candidate)。

> Note: If need HTTPS, by which WebRTC and modern browsers require, please read
> **[HTTPS API](https://github.com/ossrs/srs/wiki/v4_EN_HTTPApi#https-api)**
> and **[HTTPS Callback](https://github.com/ossrs/srs/wiki/v4_EN_HTTPCallback#https-callback)**
> and **[HTTPS Live Streaming](https://github.com/ossrs/srs/wiki/v4_EN_DeliveryHttpStream#https-flv-live-stream)**,
> however HTTPS proxy also works perfect with SRS such as Nginx.

Please read more information about SRS.

## Docker

Run SRS docker, the available images is [here](https://hub.docker.com/r/ossrs/srs/tags) :

```bash
docker run --rm -it -p 1935:1935 -p 1985:1985 -p 8080:8080 \
    ossrs/srs:4 ./objs/srs -c conf/docker.conf
```

If need to enable WebRTC, please set the CANDIDATE and expose UDP/8000 :

```bash
docker run --rm -it -p 1935:1935 -p 1985:1985 -p 8080:8080 \
    --env CANDIDATE="192.168.1.10" -p 8000:8000/udp \
    ossrs/srs:4 ./objs/srs -c conf/docker.conf
```

For HTTPS, please map the HTTPS ports, and use configs like `conf/https.*`, for example, `conf/https.docker.conf`:

```bash
CANDIDATE="192.168.1.10"
docker run --rm -it -p 1935:1935 -p 1985:1985 -p 8080:8080 -p 1990:1990 -p 8088:8088 \
    --env CANDIDATE=$CANDIDATE -p 8000:8000/udp \
    ossrs/srs:4 ./objs/srs -c conf/https.docker.conf
```

> Note: About CANDIDATE, please read [CANDIDATE](https://github.com/ossrs/srs/wiki/v4_EN_WebRTC#config-candidate)

> Note: If convert RTMP to WebRTC, please use [`rtmp2rtc.conf`](https://github.com/ossrs/srs/issues/2728#rtmp2rtc-en-guide)

> Remark: Please use your HTTPS key and cert file, please read
> **[HTTPS API](https://github.com/ossrs/srs/wiki/v4_EN_HTTPApi#https-api)**
> and **[HTTPS Callback](https://github.com/ossrs/srs/wiki/v4_EN_HTTPCallback#https-callback)**
> and **[HTTPS Live Streaming](https://github.com/ossrs/srs/wiki/v4_EN_DeliveryHttpStream#https-flv-live-stream)**,
> however HTTPS proxy also works perfect with SRS such as Nginx.

Publish stream by [FFmpeg](https://ffmpeg.org/download.html) or [OBS](https://obsproject.com/download) :

```bash
ffmpeg -re -i ./doc/source.flv -c copy -f flv rtmp://localhost/live/livestream
```

Or use docker of FFmpeg to publish, please replace the `192.168.1.10` by your IP:

```bash
docker run --rm ossrs/srs:encoder \
  ffmpeg -re -i ./doc/source.200kbps.768x320.flv -c copy -f flv rtmp://192.168.1.10/live/livestream
```

Play stream by:

* RTMP (by [VLC](https://www.videolan.org/)): rtmp://localhost/live/livestream
* H5(HTTP-FLV): [http://localhost:8080/live/livestream.flv](http://localhost:8080/players/srs_player.html?autostart=true&stream=livestream.flv&port=8080&schema=http)
* H5(HLS): [http://localhost:8080/live/livestream.m3u8](http://localhost:8080/players/srs_player.html?autostart=true&stream=livestream.m3u8&port=8080&schema=http)

Please read more information about SRS.

## Cloud Virtual Machine

SRS works well on **Cloud Virtual Machine**:

* [DigitalOcean Droplet](https://github.com/ossrs/srs-cloud/wiki/Droplet): Create SRS Droplet.
* [TencentCloud LightHouse](https://www.bilibili.com/video/BV1844y1L7dL/): Deploy SRS to Tencent LightHouse.
* [TencentCloud CVM](https://www.bilibili.com/video/BV1844y1L7dL/): Deploy SRS to Tencent CVM.
* [Binary installer for CentOS 7](https://github.com/ossrs/srs/releases), download and install SRS, use [systemctl](v4_EN_LinuxService#systemctl) to manage the service.

## K8s

Highly recommend that you [Deploy to Cloud Platforms](#v4_CN_K8s#deploy-to-cloud-platforms).

SRS provides a set of template repository for fast deploy:

* [General K8s](https://github.com/ossrs/srs-k8s-template)
* [EKS(Amazon Elastic Kubernetes Service)](https://github.com/ossrs/srs-eks-template)
* [AKS(Azure Kubernetes Service)](https://github.com/ossrs/srs-aks-template)
* [TKE(Tencent Kubernetes Engine)](https://github.com/ossrs/srs-tke-template)
* [ACK(Alibaba Cloud Container Service for Kubernetes)](https://github.com/ossrs/srs-ack-template)

Please read more information about SRS.

## Effective SRS

SRS is industrial-strength live streaming cluster, for the best conceptual integrity and the simplest implementation.
SRS provides variety of inputs, for example, [Push RTMP to SRS](v4_EN_SampleRTMP ), [Push RTSP/UDP/FLV to SRS](v4_EN_Streamer),
[Pull Stream to SRS](v4_EN_Ingest). SRS can transform the RTMP to other protocols or deliveries, for example,
[RTMP Transcode](v4_EN_SampleFFMPEG), [Snapshot]( v4_EN_Snapshot), [Forward to Other Servers](v4_EN_SampleForward),
[Transmux to HTTP-FLV](v4_EN_SampleHttpFlv), [Transmux to HLS](v4_EN_SampleHLS), [Transmux to HDS](v4_EN_DeliveryHDS),
[Transmux SRT](v4_EN_SRTWiki), [DVR to FLV/MP4](v4_EN_DVR). SRS canbe used in CDN for large stream clusters,
for example, [RTMP Cluster](v4_EN_SampleRTMPCluster)、
[OriginCluster](v4_EN_OriginCluster), [VHOST](v4_EN_RtmpUrlVhost), [Reload](v4_EN_Reload),
[HTTP-FLV Cluster](v4_EN_SampleHttpFlvCluster). Futhermore, SRS provides apis, for example,
[HTTP Callback](v4_EN_HTTPCallback), [Security](v4_EN_Security), [HTTP API](v4_EN_HTTPApi).
There're lots of [Applications](v4_EN_Sample)
in both CDN and origin servers.

[![](https://ossrs.net/wiki/images/srs-arch4-1.png)](https://ossrs.net/wiki/images/srs-arch4-1.png)

> Note: Please read https://www.processon.com/view/link/619f25c37d9c083e98adb37e for details.

> Note: Use K8S to deploy [Edge Cluster](https://github.com/ossrs/srs/wiki/v4_EN_K8s#srs-edge-cluster-for-high-concurrency-streaming)和[Origin Cluster](https://github.com/ossrs/srs/wiki/v4_EN_K8s#srs-origin-cluster-for-a-large-number-of-streams)。

<a name="deployment-guides"></a>

***Deployment Guides:***

We illustrate and explain how to deploy SRS for typical use scenarios.

* [Delivery RTMP](v4_EN_SampleRTMP): How to delivery RTMP using SRS.
* [Delivery HLS](v4_EN_SampleHLS): How to delivery RTMP and HLS using SRS.
* [Delivery HTTP FLV](v4_EN_SampleHttpFlv): How to remux RTMP to HTTP FLV stream.
* [Delivery HDS](v4_EN_DeliveryHDS): How to delivery HDS using SRS.
* [Delivery DASH](v4_EN_SampleDASH): How to delivery DASH using SRS.
* [Transmux SRT](v4_EN_SampleSRT): How to transmux SRT to live streaming.
* [Transcode](v4_EN_SampleFFMPEG): How to transcode the RTMP stream.
* [Snapshot]( v4_EN_Snapshot): How to snapshot thumbnail of RTMP stream.
* [Forward](v4_EN_SampleForward): How to forward RTMP to other servers.
* [Low latency](v4_EN_SampleRealtime): How to deploy the low latency SRS.
* [Ingest](v4_EN_SampleIngest): How to ingest other streams to SRS.
* [HTTP Server](v4_EN_SampleHTTP): How to deploy SRS as HTTP server.
* [SRS DEMO](v4_EN_SampleDemo): How to deploy the demo of SRS.
* [Projects](v4_EN_Sample): Who are using SRS.
* [Setup](v4_EN_Setup): How to setup SRS.
* [WebRTC Play](https://github.com/ossrs/srs/issues/307#issue-76908382): Play stream by WebRTC.
* [GB28181 Publish](https://github.com/ossrs/srs/issues/1500#issuecomment-606695679): Publish stream by GB28181.
* [SRT Publish](https://github.com/ossrs/srs/issues/1147#issuecomment-577469119): Publish stream by SRT.
* [HEVC/H.265](https://github.com/ossrs/srs/pull/1721#issuecomment-619460847): Supports H.265 codec.

<a name="cluster-guides"></a>

***Cluster Guides:***

The examples here are aimed for deploying and maintaining origin/edge cluster.

* [K8s](v4_EN_K8s): Use [ACK(AlibabaCloud Container Service for Kubernetes)](https://www.alibabacloud.com/product/kubernetes) to build your SRS cluster.
* [Origin Cluster](v4_EN_OriginCluster): Origin Cluster for huge streams or fault tolerance.
* [Edge Cluster: RTMP](v4_EN_SampleRTMPCluster): Edge Cluster for RTMP streaming.
* [Edge Cluster: FLV](v4_EN_SampleHttpFlvCluster): Edge Cluster for HTTP-FLV streaming.
* [Edge Cluster: HLS](v4_EN_SampleHlsCluster): Edge Cluster for HLS streaming.
* [VHOST](v4_EN_RtmpUrlVhost): Support multiple customers in the same cluster by vhost.
* [Reload](v4_EN_Reload): Apply changed config by reload.
* [Tracable Log](v4_EN_SrsLog): Debug and trace user in cluster log.
* [Log Rotate](v4_EN_LogRotate): How to rotate the log.

<a name="integration-guides"></a>

***Integration Guides:***

* [Linux Service](v4_EN_LinuxService): Start or stop SRS as service.
* [HTTP Callback](v4_EN_HTTPCallback): Use HTTP callback to hook the events of SRS.
* [HTTP API](v4_EN_HTTPApi): Get system data from HTTP API of SRS.
* [Special Control](v4_EN_SpecialControl): Some special control config for expert.

<a name="client-sdk-guide"></a>
<a name="develop-guide"></a>

***Develop Guide***

* [SRS Code Analysis](https://github.com/xialixin/srs_code_note/blob/master/doc/srs_note.md), code and arch.
* [ST coroutine analysis](https://github.com/ossrs/state-threads#analysis), the base of SRS.
* [High concurrency network server arch](https://blog.csdn.net/win_lin/article/details/8242653), the design of ST/SRS.
* [Third-party Client SDK](v4_EN_ClientSDK): For mobile platform, such as Android and iOS, there are some client SDKs to publish or play live stream.

<a name="migrate-from-nginx-rtmp"></a>

***Migrate From NGINX-RTMP:***

If you are a user of nginx-rtmp, there is a tendency to use SRS as nginx-rtmp that you already know.
Be aware of this bias and try to avoid it.

* [NG EXEC](v4_EN_NgExec): Fork/Exec external program when got some event.

<a name="user-guides"></a>

***User Guides:***

* [Quick Start][qstart]: A quick introduction of SRS, please start here.
* [Milestones](v4_EN_Product): The milestone and product design。
* [Why SRS](v4_EN_Product): Why you should choose SRS? What's the roadmap?
* [GIT Mirrors][mirrors]: The GIT mirrors of SRS to get SRS faster.
* [Main Features][features]: The features list of SRS. Some features is introduced from specified version; while some features are experiment.
* [Releases][releases]: The released versions of SRS.
* [Docs](v4_EN_Docs): The detail tech docs of SRS.
* [Compare][compare]: The comparation of SRS to other servers.
* [Performance][performance]: The performance benchmark.

<a name="join-us"></a>

***Join Us:***

* [How to file a issue to SRS?](v4_EN_HowToAskQuestion)
* [File Issue][issue]: File an issue.
* [Contact](v4_EN_Contact): Contact us by DingTalk or Wechat.

## Questions or need help?

For any help, [contact us](v4_EN_Contact).

Winlin 2020.01

[st]: https://github.com/ossrs/state-threads
[website]: http://ossrs.net

[qstart]: https://github.com/ossrs/srs/tree/4.0release#usage
[mirrors]: https://github.com/ossrs/srs/tree/4.0release#mirrors
[features]: https://github.com/ossrs/srs/tree/4.0release#features
[releases]: https://github.com/ossrs/srs/tree/4.0release#releases
[issue]: https://github.com/ossrs/srs/issues/new

[compare]: https://github.com/ossrs/srs/tree/4.0release#compare
[performance]: https://github.com/ossrs/srs/tree/4.0release#performance
