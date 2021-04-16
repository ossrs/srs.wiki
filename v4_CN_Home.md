**[HOME](Home) > [CN](#)**

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v4_CN_Home)
[![](https://cloud.githubusercontent.com/assets/2777660/22814959/c51cbe72-ef92-11e6-81cc-32b657b285d5.png)](https://github.com/ossrs/srs/wiki/v4_CN_Contact#wechat)

> 注意：SRS4属于开发版，不稳定。

## SRS Overview

SRS定位是运营级的互联网直播服务器集群，追求更好的概念完整性和最简单实现的代码。SRS提供了丰富的接入方案将RTMP流接入SRS，
包括[推送RTMP到SRS](v4_CN_SampleRTMP )、[推送RTSP/UDP/FLV到SRS](v4_CN_Streamer)、[拉取流到SRS](v4_CN_Ingest)。
SRS还支持将接入的RTMP流进行各种变换，譬如[将RTMP流转码](v4_CN_SampleFFMPEG)、[流截图]( v4_CN_Snapshot)、
[转发给其他服务器](v4_CN_SampleForward)、[转封装成HTTP-FLV流](v4_CN_SampleHttpFlv)、[转封装成HLS](v4_CN_SampleHLS)、
[转封装成HDS](v4_CN_DeliveryHDS)、[支持SRT流](v4_CN_SRTWiki)、[录制成FLV/MP4](v4_CN_DVR)。SRS包含支持大规模集群如CDN业务的关键特性，
譬如[RTMP多级集群](v4_CN_SampleRTMPCluster)、[源站集群](v4_CN_OriginCluster)、[VHOST虚拟服务器 ](v4_CN_RtmpUrlVhost)、
[无中断服务Reload](v4_CN_Reload)、[HTTP-FLV集群](v4_CN_SampleHttpFlvCluster)。此外，SRS还提供丰富的应用接口，
包括[HTTP回调](v4_CN_HTTPCallback)、[安全策略Security](v4_CN_Security)、[HTTP API接口](v4_CN_HTTPApi)、
[RTMP测速](v4_CN_BandwidthTestTool)。SRS在源站和CDN集群中都得到了广泛的[应用Applications](v4_CN_Sample)。

![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/srs-arch4-0.png)

> Note: 高清图请看 https://www.processon.com/view/link/5e3f5581e4b0a3daae80ecef

> Note: K8S部署实例参考[Edge Cluster](https://github.com/ossrs/srs/wiki/v4_CN_K8s#srs-edge-cluster-for-high-concurrency-streaming)和[Origin Cluster](https://github.com/ossrs/srs/wiki/v4_CN_K8s#srs-origin-cluster-for-a-large-number-of-streams)。

## Downloading

推荐使用[srs-docker](https://github.com/ossrs/srs-docker#usage)部署和启动SRS，
当然，SRS也提供安装包下载，请访问[**ossrs.net**][website]。
若您需要自己编译SRS，请参考[编译SRS](v4_CN_Build)。

SRS主要运行在Linux系统上，譬如Centos和Ubuntu，包括x86、x86-64、ARM和MIPS。
其他的OS可以使用[srs-docker](https://github.com/ossrs/srs-docker)开发和运行，比如macOS、Windows等。
SRS的系统偏好主要是由于[state-threads][st]导致的，它极大的简化了服务器在复杂协议的处理。

SRS是单进程模型，不支持多进程；可以使用[集群](https://mp.weixin.qq.com/s/pd9YQS0WR3hSuHybkm1F7Q)
或者[ReusePort](v4_CN_REUSEPORT)扩展多进程(多核)能力。

## Where to Go from Here

<a name="video-guides"></a>

***Video Guides:***

* [公众号专栏：SRS，知识库，重要功能和阶段性结果，解决方案和DEMO](https://mp.weixin.qq.com/mp/appmsgalbum?action=getalbum&__biz=MzA4NTQ3MzQ5OA==&scene=1&album_id=1703565147509669891&count=10#wechat_redirect)
* [公众号专栏：深度，底层技术分析，服务器模型，协议处理，性能优化等](https://mp.weixin.qq.com/mp/appmsgalbum?action=getalbum&__biz=MzA4NTQ3MzQ5OA==&scene=1&album_id=1827796744709914627&count=10#wechat_redirect)
* [公众号专栏：动态，关于最新的会议和动态，新闻，社区等](https://mp.weixin.qq.com/mp/appmsgalbum?__biz=MzA4NTQ3MzQ5OA==&action=getalbum&album_id=1683217451712299009&count=10#wechat_redirect)
* [B站专栏(视频)：SRS开源服务器](https://space.bilibili.com/430256302/channel/detail?cid=136049)
* [零声学院(视频)：SRS流媒体服务器实战](https://www.bilibili.com/video/BV1XZ4y1P7um)

<a name="solution-guides"></a>

***Solution Guides:***

* [零声学院：音视频开发为什么要学SRS流媒体服务器](https://zhuanlan.zhihu.com/p/190182314)
* [最佳实践：如何扩展你的SRS并发能力？](https://mp.weixin.qq.com/s/pd9YQS0WR3hSuHybkm1F7Q)
* [当SRS遇到K8s：快速构建高并发直播集群](v4_CN_K8S)
* [国产开源流媒体SRS4.0对视频监控GB28181的支持](https://mp.weixin.qq.com/s/VIPSPaBB5suUk7_I2oOkMw)
* [基于HLS-TS&RTMP-FLV的微信小程序点直播方案](https://mp.weixin.qq.com/s/xhScUrkoroM7Q7ziODHyMA)
* [借力SRS落地实际业务的几个关键事项](https://mp.weixin.qq.com/s/b19kBer_phZl4n4oUBOvxQ)
* [干货 | 基于SRS直播平台的监控系统之实现思路与过程](https://mp.weixin.qq.com/s/QDTtW85giKmryhvCBkyyCg)
* [Android直播实现](https://blog.csdn.net/dxpqxb/article/details/83012950)
* [SRS直播服务器与APP用户服务器的交互](https://www.jianshu.com/p/f3dfa727475a)
* [使用flvjs实现摄像头flv流低延时实时直播](https://www.jianshu.com/p/2647393f956a)
* [IOS 直播方面探索（服务器搭建，推流，拉流）](https://www.jianshu.com/p/1aa677d99d17)
* [WebRTC 的现状和未来：专访 W3C WebRTC Chair Bernard Aboba](https://mp.weixin.qq.com/s/0HzzWSb5irvpNKNnSJL6Bg)

<a name="deployment-guides"></a>

***Deployment Guides:***

* [Delivery RTMP](v4_CN_SampleRTMP): 如何部署SRS提供RTMP服务。
* [Delivery HLS](v4_CN_SampleHLS): 如何部署SRS提供RTMP和HLS服务。
* [Delivery HTTP FLV](v4_CN_SampleHttpFlv): 如何部署SRS分发FLV流。
* [Delivery HDS](v4_CN_DeliveryHDS): 如何部署SRS分发HDS流。
* [Delivery DASH](v4_CN_SampleDASH): 如何部署SRS分发DASH流。
* [Transmux SRT](v4_CN_SampleSRT): 如何部署SRS支持SRT流。
* [Transcode](v4_CN_SampleFFMPEG): 如何部署SRS对直播流转码。
* [Snapshot]( v4_CN_Snapshot): 如何对直播流截图。
* [Forward](v4_CN_SampleForward): 如何部署SRS转发RTMP流到其他服务器。
* [Low latency](v4_CN_SampleRealtime): 如何部署SRS为低延迟模式。
* [Ingest](v4_CN_SampleIngest): 如何将其他流拉到SRS作为RTMP流。
* [HTTP Server](v4_CN_SampleHTTP): 如何部署SRS为HTTP服务器。
* [SRS DEMO](v4_CN_SampleDemo): 如何启动SRS的DEMO。
* [Projects](v4_CN_Sample): 都有谁在使用SRS。
* [Setup](v4_CN_Setup): SRS安装和部署摘要。
* [WebRTC Play](https://github.com/ossrs/srs/issues/307#issue-76908382): SRS支持WebRTC播放流。
* [GB28181 Publish](https://github.com/ossrs/srs/issues/1500#issuecomment-606695679): SRS支持GB28181推流。
* [SRT Publish](https://github.com/ossrs/srs/issues/1147#issuecomment-577469119): SRS支持SRT推流。
* [HEVC/H.265](https://github.com/ossrs/srs/pull/1721#issuecomment-619460847): SRS支持H.265编码格式。

<a name="cluster-guides"></a>

***Cluster Guides:***

* [K8s](v4_CN_K8s): 如何使用[ACK(阿里云容器服务Kubernetes版)](https://www.aliyun.com/product/kubernetes)部署SRS集群。
* [Origin Cluster](v4_CN_OriginCluster): 如何支持源站集群，扩展源站能力。
* [Edge Cluster: RTMP](v4_CN_SampleRTMPCluster): 如何部署RTMP分发集群，譬如CDN支持RTMP分发。
* [Edge Cluster: FLV](v4_CN_SampleHttpFlvCluster): 如何部署HTTP-FLV分发集群，譬如CDN支持HTTP-FLV分发。
* [VHOST](v4_CN_RtmpUrlVhost): 如何一个集群支持多个用户，即Vhost。
* [Reload](v4_CN_Reload): 如何不中断服务的前提下应用新的配置，即Reload。
* [Tracable Log](v4_CN_SrsLog): 如何在集群中追溯错误和日志，基于连接的日志，排错日志。
* [Log Rotate](v4_CN_LogRotate): 如何切割服务器的日志，然后压缩或者清理。

<a name="integration-guides"></a>

***Integration Guides:***

* [Linux Service](v4_CN_LinuxService): 启动或停止服务。
* [HTTP Callback](v4_CN_HTTPCallback): 使用HTTP回调侦听SRS的事件。
* [HTTP API](v4_CN_HTTPApi): 使用SRS的HTTP API获取数据。
* [RTMP Bandwidth](v4_CN_BandwidthTestTool): 使用SRS测速接口获取带宽数据。
* [Special Control](v4_CN_SpecialControl): 一些特殊的控制配置。

<a name="migrate-from-nginx-rtmp"></a>

***Migrate From NGINX-RTMP:***

* [NG EXEC](v4_CN_NgExec): 为特殊的事件执行外部程序，譬如exec_publish，当发布流时exec外部程序。

***User Guides:***

* [Quick Start][qstart]: 使用SRS的主要功能的快速手册。您应该从这个文章入手。
* [Milestones](v4_CN_Product): SRS的路线图和产品计划。
* [Why SRS](v4_CN_Product): 为何选择SRS？SRS的路线图？
* [GIT Mirrors][mirrors]: SRS在各个主要GIT站点的镜像，代码都是保持同步的。
* [Main Features][features]: SRS的功能列表。请注意有些功能只有特定的版本才有。请注意有些功能是实验性的。
* [Releases][releases]: SRS目前已经发布的版本。
* [Docs](v4_CN_Docs): SRS的详细文档。
* [Compare][compare]: SRS和其他服务器的对比。
* [Performance][performance]: SRS的性能测试报告。

<a name="join-us"></a>

***Join Us:***

* [如何向SRS提交ISSUE？](v4_CN_HowToAskQuestion)
* [File Issue][issue]: 提交需求、Bug和反馈。
* [Contact](v4_CN_Contact): 用钉钉、微信、邮箱联系我们。

<a name="client-sdk-guide"></a>

***Develop Guide***

* [SRS代码分析](https://github.com/xialixin/srs_code_note/blob/master/doc/srs_note.md)，分析SRS结构和代码逻辑。
* [轻量线程分析](https://github.com/ossrs/state-threads#analysis)，分析SRS依赖的库ST的关键技术。
* [高性能网络服务器设计](https://blog.csdn.net/win_lin/article/details/8242653)，分析高性能网络服务器的设计要点。
* [SRS Librtmp](v4_CN_SrsLibrtmp): 使用SRS提供的librtmp客户端库，C++代码，可以在Android和iOS上编译，基于RTMP协议推送和拉取流。
* [Third-party Client SDK](v4_CN_ClientSDK): 第三方厂商提供的客户端推流和播放的SDK，一般是移动端包括Andoird和iOS。

## Questions or need help?

其他联系方式，参考[联系我们](v4_CN_Contact)

Winlin 2020.01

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
