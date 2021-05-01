**[HOME](Home) > [CN](v4_CN_Home) > [RTC](#)**

# WebRTC

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v4_CN_WebRTC)
[![](https://cloud.githubusercontent.com/assets/2777660/22814959/c51cbe72-ef92-11e6-81cc-32b657b285d5.png)](https://github.com/ossrs/srs/wiki/v4_CN_Contact#wechat)

WebRTC是通信的能力，从技术上看是两个或多个客户端，让用户具备互动的能力。
人对于延迟的感知是400ms，也就是一般的对话能顺利进行，这是RTC的核心指标。
由于端和端之间有关联，导致系统复杂度比直播高了多个数量级，这是很多问题的根源。

SRS是在2020年支持的WebRTC协议，研发的详细过程请参考[#307](https://github.com/ossrs/srs/issues/307)。
直播和RTC的协议或能力，是SRS的核心能力，新的音视频开发者，将不会区分直播和RTC，因为都是互联网视频能力。

SRS对直播和RTC这两种能力的抽象，是流(Stream)，一个流会有多个消费者(Consumer)，流之间没有关联。
基于流，我们构造了各种业务的能力，比如集群、录制、转码、转发。
基于这些业务能力，我们提供了各种场景下的DEMO，比如低延迟直播、一对一通话、多人通话、连麦等等。

开源最强大的是开放，因为开放所以和每个开发者有关系。
开源最大的问题是没有SLA，只能提供DEMO不能提供服务，也不能及时给予开发者支持。
和开源结合的云服务，弥补了开源的短板，SRS的开源方案，会和云服务对接，利用云服务的能力补充开源没有SLA的短板。

对于RTC，SRS提供两个关键的能力：
* 开源的全链路能力、方案和DEMO，能快速搭建和了解RTC系统。
* 无缝（尽量）对接云服务，平滑（尽量）迁移到云，保障业务的发展。

## Config

RTC的配置很多，详细配置参考`full.conf`，如下：

```bash
rtc_server {
    # Whether enable WebRTC server.
    # default: off
    enabled         on;
    # The udp listen port, we will reuse it for connections.
    # default: 8000
    listen          8000;
    # The exposed candidate IPs, response in SDP candidate line. It can be:
    #       *           Retrieve server IP automatically, from all network interfaces.
    #       eth0        Retrieve server IP by specified network interface name. # TODO: Implements it.
    #       $CANDIDATE  Read the IP from ENV variable, use * if not set.
    #       x.x.x.x     A specified IP address or DNS name, which can be access by client such as Chrome.
    # You can specific more than one interface name:
    #       eth0 eth1   Use network interface eth0 and eth1. # TODO: Implements it.
    # Also by IP or DNS names:
    #       192.168.1.3 10.1.2.3 rtc.me # TODO: Implements it.
    # And by multiple ENV variables:
    #       $CANDIDATE $EIP # TODO: Implements it.
    # @remark For Firefox, the candidate MUST be IP, MUST NOT be DNS name.
    # @see https://github.com/ossrs/srs/wiki/v4_CN_WebRTC#config-candidate
    # default: *
    candidate       *;
    # The IP family filter for candidate, it can be:
    #       ipv4        Filter IP v4 candidates.
    #       ipv6        Filter IP v6 candidates.
    #       all         Filter all IP v4 or v6 candidates.
    # For example, if set to ipv4, we only use the IPv4 address as candidate.
    # default: ipv4
    ip_family        ipv4;
    # Whether use ECDSA certificate.
    # If not, use RSA certificate.
    # default: on
    ecdsa           on;
    # Whether encrypt RTP packet by SRTP.
    # @remark Should always turn it on, or Chrome will fail.
    # default: on
    encrypt         on;
    # We listen multiple times at the same port, by REUSEPORT, to increase the UDP queue.
    # Note that you can set to 1 and increase the system UDP buffer size by net.core.rmem_max
    # and net.core.rmem_default or just increase this to get larger UDP recv and send buffer.
    # default: 1
    reuseport       1;
    # Whether merge multiple NALUs into one.
    # @see https://github.com/ossrs/srs/issues/307#issuecomment-612806318
    # default: off
    merge_nalus     off;
    # Whether enable the perf stat at http://localhost:1985/api/v1/perf
    # TODO: FIXME: We should enable it when refined.
    # default: off
    perf_stat       off;
    # For RTP packet and its payload cache.
    rtp_cache {
        # Whether enable the RTP packet cache.
        # default: on
        enabled on;
        # The cache size for rtp packet in MB, each object is about 300B..
        # default: 64
        pkt_size 64.0;
        # The cache size for rtp payload in MB, each object is about 40B.
        # default: 16
        payload_size 16.0;
    }
    # For RTP shared message and the large buffer cache.
    rtp_msg_cache {
        #Whether enable the RTP message(a large buffer) cache.
        # default: on
        enabled on;
        # The cache size for message object in MB, each object is about 40B.
        # default: 16
        msg_size 16.0;
        # The cache size for message large buffer in MB, each object is about 1500B.
        # default: 512
        buffer_size 512.0;
    }
    # The black-hole to copy packet to, for debugging.
    # For example, when debugging Chrome publish stream, the received packets are encrypted cipher,
    # we can set the publisher black-hole, SRS will copy the plaintext packets to black-hole, and
    # we are able to capture the plaintext packets by wireshark.
    black_hole {
        # Whether enable the black-hole.
        # default: off
        enabled off;
        # The black-hole address for session.
        addr 127.0.0.1:10000;
    }
}

vhost rtc.vhost.srs.com {
    rtc {
        # Whether enable WebRTC server.
        # default: off
        enabled     on;
        # The timeout in seconds for session timeout.
        # Client will send ping(STUN binding request) to server, we use it as heartbeat.
        # default: 30
        stun_timeout    30;
        # The strict check when process stun.
        # default: off
        stun_strict_check on;
        # The role of dtls when peer is actpass: passive or active
        # default: passive
        dtls_role  passive;
        # The version of dtls, support dtls1.0, dtls1.2, and auto
        # default: auto
        dtls_version auto;
        # Drop the packet with the pt(payload type), 0 never drop.
        # default: 0
        drop_for_pt 0;
        ###############################################################
        # For transmuxing RTMP to RTC, the strategy for bframe.
        #       keep        Keep bframe, which may make browser with playing problems.
        #       discard     Discard bframe, maybe cause browser with little problems.
        # default: discard
        bframe      discard;
        # For transmuxing RTMP to RTC, the strategy for aac audio.
        #       transcode   Transcode aac to opus.
        #       discard     Discard aac audio packet.
        # default: transcode
        aac         transcode;
    }
    # For NACK.
    nack {
        # Whether support NACK.
        # default: on
        enabled on;
        # Whether directly use the packet, avoid copy.
        # default: on
        no_copy on;
    }
    # For TWCC.
    twcc {
        # Whether support TWCC.
        # default: on
        enabled on;
    }
    ###############################################################
    # For transmuxing RTMP to RTC, it will impact the default values if RTC is on.
    # Whether enable min delay mode for vhost.
    # default: on, for RTC.
    min_latency     on;
    play {
        # set the MW(merged-write) latency in ms.
        # @remark For WebRTC, we enable pass-timestamp mode, so we ignore this config.
        # default: 0 (For WebRTC)
        mw_latency      0;
        # Set the MW(merged-write) min messages.
        # default: 0 (For Real-Time, that is min_latency on)
        # default: 1 (For WebRTC, that is min_latency off)
        mw_msgs         0;
    }
}
```

第一部分，`rtc_server`是全局的RTC服务器的配置，部分关键配置包括：
* `listen`：侦听的RTC端口，注意是UDP协议。
* `candidate`：服务器提供服务的IP地址，由于RTC的特殊性，必须配置这个地址。
* `ecdsa`：服务器自动生成的证书种类，ECDSA或RSA，是否用ECDSA。

第二部分，每个vhost中的RTC配置，部分关键配置包括：
* `rtc.stun_timeout`：会话超时时间，单位秒。
* `rtc.dtls_role`：DTLS角色，active就是DTLS Client(主动发起)，passive是DTLS Server(被动接受)。
* `nack`：关于NACK的配置，RTC的重传的配置。
* `twcc`：关于TWCC的配置，RTC的反馈机制。

## Config: Candidate

由于`candidate`特别、特别、特别的重要，大概有1/3的朋友的问题都是这个配置不对。
只要`candidate`配置不对，一定会出问题，没有其他可能，是一定会出问题。

其实，`candidate`就是服务器的`候选地址`，客户端可以连接的地址`ip:port`，在SDP交换中，
就有个`candidate`的信息，比如服务器回的answer可能是这样：

```bash
type: answer, sdp: v=0
a=candidate:0 1 udp 2130706431 192.168.3.6 8000 typ host generation 0
```

上面SDP中的`192.168.3.6 8000`，就是`candidate listen`这两个配置，即服务器的IP和端口。
既然是服务器的IP，那么目前有几种方式可以配置：
* 直接配置成固定的IP，比如：`candidate 192.168.3.6;`
* 用命令`ifconfig`获取本机的内网IP，通过环境变量传递给SRS，比如：`candidate $CANDIDATE;`
* 自动获取，先读取环境变量，然后获取本机网卡的IP，比如：`candidate *;`
* 在url中通过`?eip=x`指定，比如：`webrtc://192.168.3.6/live/livestream?eip=192.168.3.6`

目前还未实现的方式：
* 自动获取网卡的配置，需要配置过滤条件，有可能有IPv6地址，或者多个网卡。比如：`candidate eth0; ip_family ipv4;`
* 配置成域名，SRS解析域名获取IP地址，因为有些终端可能不支持域名只支持IP。比如：`candidate ossrs.net;`
* 配置多个IP、域名、网卡。比如：`candidate eth0 192.168.3.6 ossrs.net;`

简单来说，如果在SRS运行的服务器上，运行`ifconfig`获取的IP地址，是客户端访问不了的地址，
就必须通过配置`candidate`，指定一个客户端能访问的地址。

通过`ifconfig`获取本机IP：

```bash
# For macOS
ifconfig en0 inet| grep 'inet '|awk '{print $2}'

# For CentOS
ifconfig eth0|grep 'inet '|awk '{print $2}'
```

设置环境变量，然后启动SRS：

```bash
# For macOS
env CANDIDATE=$(ifconfig en0 inet| grep 'inet '|awk '{print $2}') \
./objs/srs -c conf/rtc.conf
```

> Note：这里以macOS为例，CentOS可以参考上面获取IP的方法。

用Docker方式运行SRS，设置环境变量的方法：

```bash
docker run --rm --env CANDIDATE=$(ifconfig en0 inet| grep 'inet '|awk '{print $2}') \
  -p 1935:1935 -p 8080:8080 -p 1985:1985 -p 8000:8000/udp \
  registry.cn-hangzhou.aliyuncs.com/ossrs/srs:v4.0.91 \
  objs/srs -c conf/rtc.conf
```

> Note：Docker的详细用法参考[srs-docker](https://github.com/ossrs/srs-docker/tree/v4#usage)，
> 镜像地址和可用的版本参考[这里](https://hub.docker.com/r/ossrs/srs/tags)或[这里](https://cr.console.aliyun.com/repository/cn-hangzhou/ossrs/srs/images)。

## Stream URL

直播和WebRTC的基本概念都是流(Stream)，流的URL定义有很高的概念一致性，
参考下面SRS的几个演示流：

* [webrtc://d.ossrs.net/live/livestream](http://ossrs.net/players/rtc_player.html?vhost=d.ossrs.net&server=d.ossrs.net&port=1985&autostart=true)
* [http://d.ossrs.net/live/livestream.flv](http://ossrs.net/players/srs_player.html?app=live&stream=livestream.flv&server=d.ossrs.net&port=80&autostart=true&vhost=d.ossrs.net&schema=http)
* rtmp://d.ossrs.net/live/livestream

在线演示，WebRTC推流，WebRTC播放：

* 推流：[webrtc://d.ossrs.net/live/show](https://ossrs.net/players/rtc_publisher.html?vhost=d.ossrs.net&server=d.ossrs.net&api=443&autostart=true&schema=https&stream=show)
* 播放：[webrtc://d.ossrs.net/live/show](https://ossrs.net/players/rtc_player.html?vhost=d.ossrs.net&server=d.ossrs.net&api=443&autostart=true&schema=https&stream=show)

> Remark: 可能会比较卡，因为服务器支持3个并发观看。

> Remark: 默认静音(WebRTC自动播放要求的)，可以点右下角小喇叭开启声音。

> Remark: 由于Flash已经被禁用，RTMP流无法在Chrome播放，请使用VLC播放。

> Remark: 推流时，必须是HTTPS页面，当然本机localhost没这个限制。

本机启动SRS(参考[usage](https://github.com/ossrs/srs/tree/4.0release#usage))，开启直播和RTC，对应的流地址是：

* VLC(RTMP): rtmp://localhost/live/livestream
* H5(HTTP-FLV): [http://localhost:8080/live/livestream.flv](http://localhost:8080/players/srs_player.html?autostart=true&stream=livestream.flv&port=8080&schema=http)
* H5(HLS): [http://localhost:8080/live/livestream.m3u8](http://localhost:8080/players/srs_player.html?autostart=true&stream=livestream.m3u8&port=8080&schema=http)
* H5(WebRTC): [webrtc://localhost/live/livestream](http://localhost:8080/players/rtc_player.html?autostart=true)

SRS的URL定义，遵守的是HTTP的URL定义，不同的流的schema不同，比如RTC的是`webrtc`。

## RTMP to RTC

WebRTC可以作为直播的一个播放器，播放直播流，延迟比RTMP还要低，更能抗网络抖动。

本机启动SRS(参考[usage](https://github.com/ossrs/srs/tree/4.0release#usage))，以macOS为例：

```bash
docker run --rm --env CANDIDATE=$(ifconfig en0 inet| grep 'inet '|awk '{print $2}') \
  -p 1935:1935 -p 8080:8080 -p 1985:1985 -p 8000:8000/udp \
  registry.cn-hangzhou.aliyuncs.com/ossrs/srs:v4.0.91 \
  objs/srs -c conf/rtc.conf
```

使用RTMP推流到本机：

```bash
docker run --rm --network=host ossrs/srs:encoder ffmpeg -re -i ./doc/source.flv \
  -c copy -f flv -y rtmp://localhost/live/livestream
```

可播放的流地址：

* WebRTC播放：[webrtc://localhost/live/livestream](http://localhost:8080/players/rtc_player.html?autostart=true)
* HTTP-FLV播放：[http://localhost:8080/live/livestream.flv](http://localhost:8080/players/srs_player.html?autostart=true&stream=livestream.flv&port=8080&schema=http)

## RTC to RTC

WebRTC本身是可以推流和拉流的，全链路延迟都很低。

本机启动SRS(参考[usage](https://github.com/ossrs/srs/tree/4.0release#usage))，以macOS为例：

```bash
docker run --rm --env CANDIDATE=$(ifconfig en0 inet| grep 'inet '|awk '{print $2}') \
  -p 1935:1935 -p 8080:8080 -p 1985:1985 -p 8000:8000/udp \
  registry.cn-hangzhou.aliyuncs.com/ossrs/srs:v4.0.91 \
  objs/srs -c conf/rtc.conf
```

演示，WebRTC推流和播放，链接：

* WebRTC推流：[webrtc://localhost/live/show](http://localhost:8080/players/rtc_publisher.html?stream=show&autostart=true)
* WebRTC播放：[webrtc://localhost/live/show](http://localhost:8080/players/rtc_player.html?stream=show&autostart=true)

Winlin 2020.03
