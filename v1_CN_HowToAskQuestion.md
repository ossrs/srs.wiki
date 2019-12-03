**[HOME](Home) > [CN(1.0)](v1_CN_Home) > [FAQ](#)**

## Step

![](http://ossrs.net:8000/gif/v1/sls.gif?site=github.com&path=/wiki/v1_CN_HowToAskQuestion)
[![](https://cloud.githubusercontent.com/assets/2777660/22814959/c51cbe72-ef92-11e6-81cc-32b657b285d5.png)](https://github.com/ossrs/srs/wiki/v1_CN_Contact#wechat)

如果你遇到了问题，请按照下面的步骤：

1. 基本的提问要求，请参考：[如何正确提问](https://github.com/winlinvip/How-To-Ask-Questions-The-Smart-Way/blob/master/README-zh_CN.md)
1. 首先，阅读下面的[常见问题](#faq)，大部分问题都是重复的，我会不断更新这个wiki。
1. 然后，在[issues][issues]中搜索下你的问题，看是否出现过。我会列出每个issue详细的解决方案，以及分析过程。
1. 再次，读一读相关的[wiki][wiki]，譬如HLS读读HLS的wiki，集群问题读读Edge的wiki。
1. 如果还是没有解决，可以在[微信群里][group]问问别人，看是否有知道的。
1. 最后一招，提[issues][new]吧，请按照[提ISSUE规则](#file-issue)来提你的Issue。

## FAQ

提问前需要做什么？确保别人已经碰到过类似的问题，或者wiki中已经说明了，这种问题就不要提了，不然就容易招人不待见(Not wait to see)。

下面是一些基本的问题：

* 为何我的SRS性能那么差，总是崩溃，出各种问题？请使用release版本分支，譬如[1.0](https://github.com/ossrs/srs/tree/1.0release)或[2.0](https://github.com/ossrs/srs/tree/2.0release)，不要使用develop分支。
* SRS如何支持点播？如何支持消息分发？如何支持HTTPS？如何支持时移？如何支持P2P？这些都是确定的SRS不会支持的功能，这不是SRS的目标。

下面的问题也经常问到：

* 为何OBS推流失败？SRS显示找不到流名称？是因为OBS的翻译很扑街(Poor guy)，参考[#796](https://github.com/ossrs/srs/issues/796)
* 如何支持HTTPS？如何支持HTTPS-FLV？参考[#792](https://github.com/ossrs/srs/issues/792)
* 如何编译？SRS需要什么硬件环境？SRS需要什么软件环境？ 参考[Build](v2_CN_Build)
* 为何看不到流？可能是防火墙问题，参考[Build](v2_CN_Build)
* 如何搭建集群：参考[Cluster](v1_Cluster)
* 如何测SRS性能：参考[Performance](v1_CN_Performance)
* SRS的授权是MIT？参考[License](https://github.com/ossrs/srs/blob/develop/LICENSE)
* 如何看SRS的DEMO？如何一步一步编译SRS的DEMO？参考[Readme](v1_CN_SampleDemo)
* SRS的主要作者是谁？参考[Readme](https://github.com/ossrs/srs/tree/2.0release#authors)
* SRS的架构是什么？参考[Readme](https://github.com/ossrs/srs/tree/2.0release#architecture)
* SRS的功能有哪些，哪些是开发中的？参考[Readme](https://github.com/ossrs/srs/tree/2.0release#summary)
* SRS发布的版本有哪些？参考[Readme](https://github.com/ossrs/srs/tree/2.0release#releases)
* SRS和Nginx-Rtmp/CRtmpServer/Red5/Wowza/FMS/Helix相比，优势在哪里？参考[Readme](https://github.com/ossrs/srs/tree/2.0release#compare)以及[Product](v1_CN_Compare)
* SRS最近有哪些更新？参考[Change Logs](https://github.com/ossrs/srs/tree/develop#change-logs)
* 都有谁在用SRS？如何在CDN中部署SRS？如何部署SRS源站后经过多个CDN分发？为何要自己搭源站？参考[Applications](v1_CN_Sample)

没有找到你的问题？试试其他的[步骤](#step)

## File Issue

简单的说，提交bug，或者问问题时，请说明以下情况：
* 系统：什么操作系统？32位还是64位？编译器版本多少？
* 编码器：用什么编码器？版本是什么？编码参数是什么？流地址是什么？
* 服务器：用SRS什么版本？配置是什么？日志是什么？
* 客户端：用什么客户端？版本是什么？
* 问题和重现步骤：问题是什么？重现步骤是什么？

没有找到你的问题？试试其他的[步骤](#step)

Winlin 2014.1

[wiki]: https://github.com/ossrs/srs/wiki/Home
[issues]: https://github.com/ossrs/srs/issues?q=
[group]: https://github.com/ossrs/srs/wiki/v1_CN_Contact#wechat
[new]: https://github.com/ossrs/srs/issues/new
