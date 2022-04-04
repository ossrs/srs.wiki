**[HOME](Home) > [CN](v4_CN_Home) > [HLS](#)**

# NGINX for HLS

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v4_CN_NginxForHLS)
[![](https://ossrs.net/wiki/images/wechat-badge4.svg)](Contact#wechat)
[![](https://ossrs.net/wiki/images/srs-faq.svg)](https://github.com/ossrs/srs/issues/2716)

> Note: 如果觉得Github的Wiki访问太慢，可以访问 [Gitee](https://gitee.com/ossrs/srs/wikis/v4_CN_NginxForHLS) 镜像。

边缘集群（Edge Cluster）就是为了解决很多人观看的问题，可以支持非常多的人观看直播流。注意：

* SRS Edge只支持直播流协议，比如RTMP或HTTP-FLV等，参考[RTMP Edge Cluster](v4_CN_SampleRTMPCluster)。
* SRS Edge不支持HLS或DASH等切片的直播流，本质上它们不是流，就是文件分发。
* SRS Edge不支持WebRTC的流分发，这不是Edge设计的目标，WebRTC有自己的集群方式。

本文描述的就是HLS或DASH等切片的边缘集群，基于NGINX实现，所以也叫NGINX Edge Cluster。

## Work with SRS Edge Server

NGINX边缘集群，也可以和SRS Edge Server一起工作，可以实现HLS和HTTP-FLV的分发。

```text
+------------+           +------------+
| SRS Origin +--RTMP-->--+ SRS Edge   +
+-----+------+           +----+-------+
      |                       |               +------------+
      |                       +---HTTP-FLV->--+   NGINX    +              +-----------+
      |                                       +   Edge     +--HLS/FLV-->--+ Visitors  +
      +-------HLS--->-------------------------+   Cluster  +              +-----------+
                                              +------------+
```

实现起来很简单，只需要在NGINX的服务器上，部署一个SRS，并让NGINX工作在反向代理模式就可以。

```text
# For SRS streaming, for example:
#   http://r.ossrs.net/live/livestream.flv
location ~ /.+/.*\.(flv)$ {
   proxy_pass http://127.0.0.1:8080$request_uri;
}
```

这样HLS由NGINX管理缓存和回源，而FLV则由SRS Edge缓存和回源。

未完待续...