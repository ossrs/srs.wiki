**[HOME](Home) > [EN(1.0)](v1_EN_Home) > [Product](#)**

# SRS Roadmap

About the SRS History, Vision and Roadmap.

## BigThanks

2013.9, I leave ChinaCache and create SRS at 2013.10 to show how to codec the RTMP for colleagues to maintain the SmartServer, which is for ChinaCache written by winlin.

2013.10, I join Chnvideo as the team leader of developers. Chnvideo encoder used to publish streams to nginx-rtmp before, but nginx-rtmp always crashed or had timestamp faults, so Chnvideo started to use SRS as the RTMP server.

2013.4, supported arm and mips, for example, raspberry-pi, cubieboard, and hiwifi. Most of the important SRS features were created during this period, for example: transcode, forward, ingest, DVR and edge.

2014.5, feature freeze, began to test and fix bug. Chnvideo planning to use SRS in some products.

2014.10，[SRS1.0][p1.0release] beta is OK, waiting for bug reports and fixes and then 1.0 will be released at 2014.12. SRS 1.0, total of 1 year, [17][releases]milestones, [7][1.0release] mainline versions, 223 revisions, 43700 lines of feature code, 15616 lines of utest code, 1803 commits, [161][issues] bugs and features, [117][1.0release] bugs fixed, [1][1.0release] OS supported (Linux), 4 CPU architectures (x86/x64/arm/mips), [11][1.0release] kernel features( origin、 [edge](v1_EN_Edge)、 [vhost](v1_EN_RtmpUrlVhost)、 [transcode](v1_EN_FFMPEG)、 [ingest](v1_EN_Ingest)、 [DVR](v1_EN_DVR)、 [forward](v1_EN_FFMPEG)、 [HTTP-API](v1_EN_HTTPApi)、 [HTTP-callback](v1_EN_HTTPCallback)、 [reload](v1_EN_Reload)、 [traceable-log](v1_EN_SrsLog))，[35][1.0release] features，[58](v1_EN_Home) wiki，[2][authors] primary authors，[12][authors] contributors，[14][donations] donations，ChinaCache、VeryCloud、VeryCDN、Tsinghua [use or develop on SRS](v1_EN_Sample)，100 companies use SRS.

2014.10 start [SRS2.0](v1_EN_Product#release20) development，6 months to complete，To research and master st, simplify client packet send model, and refine other small features. [Other features](v1_EN_Product#backlog) postponed to 3.0+。

2017.3.3, [SRS2.0 r0](https://github.com/ossrs/srs/releases/tag/v2.0-r0) was released, although delayed about 24 months. I was too busy and had very little time to push SRS. At early 2017, I got about 2 months to release SRS2.0, for I quit my job. Comparing 2.0 to 1.0, we spent 879 days(+100%), published 234 minor versions(+5%), pushed 1550 commits(+80%), averaged 1.78 commit per day(-60%), wrote 26.9k lines of code(+45%), fixed 229 issues(+27%). Please enjoy SRS2! For more information about SRS2r0, click [here](http://mp.weixin.qq.com/s/DJaRjZ_ItmpdUkA23cn5Dw).

Thanks to myself for creating, architecting, coding, testing and writing the wiki for SRS. Thanks to my parents and teachers. Thanks to my colleagues who helped me. Thanks to all contributors and users of SRS. Let's push SRS to be better together~

SRS will be a very important member in server software development.

## Vision

SRS is industrial-strength live streaming cluster, for the best conceptual integrity and the simplest implementation.

* Industrial-strength: SRS provides a high availability (right now we know of a Chinese CDN using SRS to deliver 100Gbps+ of live streaming media), high performance, industrial strength Internet live video streaming solution with traceable logs, reloading and vhost support.
* Internet: SRS is refined again and again to get the best conceptual integrity and the simplest implementation, because the internet application changes every day and evolves very fast, for everyone to master SRS in very short time.
* Live Streaming: SRS will never support both VOD and Live, because these two kinds of streaming are very very different. We recommend that VOD use HTTP, and live which requires low latency use RTMP, while both RTMP and HTTP are okay for live without low latency requirements.
* Conceptual Integrity: SRS will be refined again and again until the code is frozen for release. The conceptual integrity is refined again and again. For example, we will figure out the traceable log, which involves identifying an identifier for each connection, and a server ID in the RTMP response, and upnode ID for the edge.
* Simplest Implementation: SRS will never add features which are very hard to implement, and we will figure out the simplest architecture and logic for the code. We will do our best to keep the code as simple as we can. Maybe SRS does not provide lots of features, maybe the code is not elegant, but it's the  simplest we can achieve.

Notes: for conceptual integrity refer to Brooks.

## Release1.0

Dev code: HuKaiqun, my teacher.

[SRS release 1.0][1.0release], developed about 1 year, with these main goals:

- [x] Live stream for internet applications: RTMP and HLS stream delivery, supporting any origin, encoder and player.
- [x] Dozens of features, such as Foward, Transcode, Ingest, and DVR for example, so that you can build your application very fast and stably. Compared to FMS, where the user needs a server-side DVR script and to click the DVR button on FMLE, SRS only need 3 lines of configuration to enable the DVR feature.
- [x] Features for CDN, for example: vhosts, HTTP API, reloading, traceable logs and a wiki. Vhost is very important for CDN to serve multiple customers specified by vhost on the same live streaming platform. Reload is necessary to make adjustments at any time. Traceability to figure out what happens when a problem occurs.
- [x] Full utest and benchmark mechanism: utest for core, kernel, protocol and some components of the application. Performance bechmarking by gperf and gprof.
- [x] For ARM and MIPS, SRS can run on raspberry-pi and cubieboard.
- [x] High performance: supports 2.7k clients.

[SRS Release 1.0][1.0release] already released at 2014.12.5.

## Release2.0

Dev code: ZhouGuowen, my teacher.

[SRS release 2.0][2.0release], developed about 1 year, with these main goals:

- [x] Support English wiki (EN+CN).
- [x] Enhance performance, supports playing 10k+ streams and publishing 4.5k+ streams. Read [#194][bug194], [#237][bug237] and [#251][bug251].
- [x] The srs-librtmp supports publishing h.264 and aac raw stream. Read [#66][bug66] and [#212][bug212].
- [x] Research and simplify st, remove platform code to only support linux/arm. Read [#182][bug182].
- [x] Support srs-librtmp compilation on windows, read [bug #213][bug213] and [srs-librtmp][librtmp].
- [x] Simplify the handshake, use template method to remove union. Read [#235][bug235].
- [x] The srs-librtmp supports hijack io for [srs-bench][load].
- [x] Support min-latency(realtime) mode, 0.1s+ latency. Read [#257][bug257].
- [x] Support security features allow/deny publish/play all/ip. Read [#211][bug211].
- [x] Support [custom dvr path][bug179] and [dvr http callback][bug274].
- [x] Rewrite the embedded HTTP server, refer to go HTTP. Read [#277][bug277].
- [x] Remux RTMP to HTTP flv/mp3/aac/ts live stream, read [#293][bug293].
- [x] Enhanced DVR, support append/callback, read [#179][bug179].
- [x] Enhanced HTTP API, support query stream/vhost, read [#316][bug316].
- [x] Support HSTRS(http stream trigger ramp source), for HTTP-FLV standby and edge server, read [#324][bug324].
- [x] [experimental]Support HDS, read [#328][bug328].
- [x] [experimental]Support push MPEG-TS over UDP to SRS, read [#250][bug250].
- [x] [experimental]Support push RTSP to SRS, read [#133][bug133].
- [x] [experimental]Support remote console management, read [console][console].
- [x] Other micro changes.

[SRS Release 2.0][2.0release] released at 2017.3.3.

## Release3.0

Dev code: OuXuli, my college teacher, the founder of QGZXOL.

[SRS release 3.0[3.0release] is developing now. The main goals may include:

- [x] Support NGINX-RTMP style EXEC, read [#367][bug367].
- [x] Support NGINX-RTMP style dvr control module, read [#459][bug459].
- [x] Support HTTP Security Raw Api, read [#459][bug459], [#470][bug470], [#319][bug319].
- [x] Support snapshot thumbnail by HttpCallback and Transcoder, read [#502][bug502].
- [x] [experimental]Support MPEG-DASH, the future streaming protocol, read [#299][bug299].
- [x] [experimental]Support Integration with Kafka/Spark Big-Data system, read [#467][bug467].
- [x] Rewrite the error and log, use complex error, read [#913][bug913].
- [ ] Enhance UTest, cover almost all kernel code, read [#1042][bug1042].
- [ ] Rewrite the error handle workflow, read [#1043][bug1043].
- [ ] Study English and rewrite the English WIKI, read [#967][bug967].
- [ ] Support Origin Cluster for Load Balance and Fault Tolarence, read [#464][bug464], [RTMP 302][bug92].
- [ ] Support H.265, push HLS/HTTP-TS with H.265, read [#465][bug465].
- [ ] Enhance HTTP-FLV, fix some issues, read [#288][bug288-1].

[SRS Release 3.0][3.0release] no plan for release.

## Backlog

SRS 3.0+ features backlog:

* HTTP Streaming：[HTTP API Authencation][bug83]，[Callback for HTTP][bug52]，[HTTP-MP4 Streaming][bug174]
* Enhanced RTMP: [Forward Call][bug106]，[RTMP Token][bug71]，[AMF3][bug131]，[SharedObject][bug132]，[Multiple Streams per Connection][bug156]，[Forward With extra params][bug163]，[Edge with extra params][bug164]，[RTMFP][bug93]
* Realtime：[FRSC][bug90]，[UDP in cluster][bug94]
* Research SRS.GO implementation, read [SRS.GO project][srs_go] and the [GO Benchmark][blog_go].

SRS features: The best or nothing!

Winlin, 2014.10

[bug133]: https://github.com/ossrs/srs/issues/133
[bug94]: https://github.com/ossrs/srs/issues/94
[bug90]: https://github.com/ossrs/srs/issues/120
[bug93]: https://github.com/ossrs/srs/issues/93
[bug164]: https://github.com/ossrs/srs/issues/164
[bug163]: https://github.com/ossrs/srs/issues/163
[bug156]: https://github.com/ossrs/srs/issues/156
[bug132]: https://github.com/ossrs/srs/issues/132
[bug131]: https://github.com/ossrs/srs/issues/131
[bug71]: https://github.com/ossrs/srs/issues/71
[bug92]: https://github.com/ossrs/srs/issues/92
[bug106]: https://github.com/ossrs/srs/issues/106
[bug174]: https://github.com/ossrs/srs/issues/174
[bug52]: https://github.com/ossrs/srs/issues/52
[bug83]: https://github.com/ossrs/srs/issues/83
[bug130]: https://github.com/ossrs/srs/issues/130
[bug250]: https://github.com/ossrs/srs/issues/250
[bug324]: https://github.com/ossrs/srs/issues/324
[bug328]: https://github.com/ossrs/srs/issues/328
[bug316]: https://github.com/ossrs/srs/issues/316
[bug179]: https://github.com/ossrs/srs/issues/179
[bug293]: https://github.com/ossrs/srs/issues/293
[bug136]: https://github.com/ossrs/srs/issues/136
[bug513]: https://github.com/ossrs/srs/issues/513
[bug194]: https://github.com/ossrs/srs/issues/194
[bug237]: https://github.com/ossrs/srs/issues/237
[bug251]: https://github.com/ossrs/srs/issues/251
[bug66]: https://github.com/ossrs/srs/issues/66
[bug212]: https://github.com/ossrs/srs/issues/212
[bug182]: https://github.com/ossrs/srs/issues/182
[bug213]: https://github.com/ossrs/srs/issues/213
[bug235]: https://github.com/ossrs/srs/issues/235
[bug257]: https://github.com/ossrs/srs/issues/257#issuecomment-66773208
[bug211]: https://github.com/ossrs/srs/issues/211
[bug179]: https://github.com/ossrs/srs/issues/179
[bug274]: https://github.com/ossrs/srs/issues/274
[bug277]: https://github.com/ossrs/srs/issues/277
[bug367]: https://github.com/ossrs/srs/issues/367
[bug464]: https://github.com/ossrs/srs/issues/464
[bug465]: https://github.com/ossrs/srs/issues/465
[bug299]: https://github.com/ossrs/srs/issues/299
[bug466]: https://github.com/ossrs/srs/issues/466
[bug467]: https://github.com/ossrs/srs/issues/467
[bug468]: https://github.com/ossrs/srs/issues/468
[bug367]: https://github.com/ossrs/srs/issues/367
[bug459]: https://github.com/ossrs/srs/issues/459
[bug470]: https://github.com/ossrs/srs/issues/470
[bug319]: https://github.com/ossrs/srs/issues/319
[bug152]: https://github.com/ossrs/srs/issues/152
[bug913]: https://github.com/ossrs/srs/issues/913
[bug502]: https://github.com/ossrs/srs/issues/502#issuecomment-149428960
[bug967]: https://github.com/ossrs/srs/issues/967
[bug288-1]: https://github.com/ossrs/srs/issues/288#issuecomment-326446426
[bug1043]: https://github.com/ossrs/srs/issues/1043
[bug1042]: https://github.com/ossrs/srs/issues/1042

[3.0release]: https://github.com/ossrs/srs/tree/develop
[2.0release]: https://github.com/ossrs/srs/tree/2.0release
[1.0release]: https://github.com/ossrs/srs/tree/1.0release
[p2.0release]: https://github.com/ossrs/srs/wiki/v1_EN_Product#release20
[p1.0release]: https://github.com/ossrs/srs/wiki/v1_EN_Product#release10
[backlog]: https://github.com/ossrs/srs/wiki/v1_EN_Product#backlog
[donations]: https://github.com/ossrs/srs/blob/develop/DONATIONS.txt
[issues]: https://github.com/ossrs/srs/issues
[releases]: https://github.com/ossrs/srs/releases
[authors]: https://github.com/ossrs/srs/tree/develop#authors
[librtmp]: https://github.com/winlinvip/srs.librtmp
[load]: https://github.com/ossrs/srs-bench
[console]: http://ossrs.net:1985/console

[blog_go]: http://blog.csdn.net/win_lin/article/details/41379799
[srs_go]: https://github.com/winlinvip/srs.go

