[**HOME**](Home) > [**CN(1.0)**](v1_CN_Home) > [**HowToAskQuestion**](v1_CN_HowToAskQuestion)

## Step

如果你遇到了问题，请按照下面的步骤：

1. 首先，阅读下面的[常见问题](v1_CN_HowToAskQuestion#faq)，大部分问题都是重复的，我会不断更新这个wiki。
1. 然后，在[issues][issues]中搜索下你的问题，看是否出现过。我会列出每个issue详细的解决方案，以及分析过程。
1. 再次，读一读相关的[wiki][wiki]，譬如HLS读读HLS的wiki，集群问题读读Edge的wiki。
1. 如果还是没有解决，可以在[微信群里][group]问问别人，看是否有知道的。
1. 最后一招，提[issues][new]吧。

## FAQ

提问前需要做什么？确保别人已经碰到过类似的问题，或者wiki中已经说明了，这种问题就不要提了。

下面是一些基本的问题：

* 为何我的SRS性能那么差，总是崩溃，出各种问题？请使用release版本分支，譬如[1.0](https://github.com/ossrs/srs/tree/1.0release)或[2.0](https://github.com/ossrs/srs/tree/2.0release)，不要使用develop分支。
* SRS如何支持点播？如何支持消息分发？如何支持HTTPS？如何支持时移？如何支持P2P？这些都是确定的SRS不会支持的功能，这不是SRS的目标。

下面的问题也经常问到：

* 如何编译：参考[Build](v1_CN_Build)
* SRS需要什么硬件环境：参考[Build](v1_CN_Build)
* SRS需要什么软件环境：参考[Build](v1_CN_Build)
* 为何看不到流？可能是防火墙问题，参考[Build](v1_CN_Build)
* 如何搭建集群：参考[Cluster](v1_Cluster)
* 如何测SRS性能：参考[Performance](v1_CN_Performance)
* SRS的授权是MIT？参考[License](https://github.com/ossrs/srs/blob/master/LICENSE)
* 如何看SRS的DEMO？参考[Readme](https://github.com/ossrs/srs/tree/1.0release#usagesimple)
* 如何一步一步编译SRS的DEMO？参考[Readme](https://github.com/ossrs/srs/tree/1.0release#usagedetail)
* SRS的主要作者是谁？参考[Readme](https://github.com/ossrs/srs/tree/1.0release#authors)
* SRS的架构是什么？参考[Readme](https://github.com/ossrs/srs/tree/1.0release#architecture)
* SRS的功能有哪些，哪些是开发中的？参考[Readme](https://github.com/ossrs/srs/tree/1.0release#summary)
* SRS发布的版本有哪些？参考[Readme](https://github.com/ossrs/srs/tree/1.0release#releases)
* SRS和Nginx-Rtmp/CRtmpServer/Red5/Wowza/FMS/Helix相比，优势在哪里？参考[Readme](https://github.com/ossrs/srs/tree/1.0release#compare)
* SRS最近有哪些更新？参考[Change Logs](https://github.com/ossrs/srs#change-logs)

没有找到你的问题？试试其他的[步骤](v1_CN_HowToAskQuestion#step)

## File Issue

提问或者提issue时，需要收集以下重要信息：
* 问题描述：先描述问题。
* 运行环境：操作系统（位数，版本），服务器多少台，服务器IP等信息
* 网络架构：编码器如何推流到SRS，SRS如何分发到播放器。
* SRS的版本：请给出SRS的版本，请用release版本，不要用develop开发版。执行命令获取SRS的版本：`./objs/srs -v`
* 编码器推流方式：不要简单的说用ffmpeg推流，要说明具体的方式，譬如具体的命令行。
* SRS的配置文件：请不要说看的是哪个wiki，因为wiki上的一般和你的不完全一样，直接把配置文件内容粘贴出来。
* SRS的启动脚本：请不要说用的README的启动方式，给出具体的启动方式，譬如启动命令行。
* 客户端播放的方式：不要说客户端播放不了，应该说明详细的播放方式，以及日志。
* SRS服务器日志：把SRS服务器日志发出来，可以和配置一起打个包。

简单的说，提交bug，或者问问题时，说明以下情况：
* 系统：什么操作系统？32位还是64位？编译器版本多少？
* 编码器：用什么编码器？版本是什么？编码参数是什么？流地址是什么？
* 服务器：用SRS什么版本？配置是什么？日志是什么？
* 客户端：用什么客户端？版本是什么？
* 问题和重现步骤：问题是什么？重现步骤是什么？

这个问题就很快能得到排查，开发人员能按照重现步骤进行复现。

Winlin 2014.1

[wiki]: https://github.com/ossrs/srs/wiki/Home
[issues]: https://github.com/ossrs/srs/issues?q=
[group]: https://github.com/ossrs/srs/wiki/v1_CN_Contact#wechat
[new]: https://github.com/ossrs/srs/issues/new
