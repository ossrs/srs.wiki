**[HOME](Home) > [EN(1.0)](v1_EN_Home) > [How to Ask Question](#)**

## Step

![](http://ossrs.net:8000/gif/v1/sls.gif?site=github.com&path=/wiki/v1_EN_HowToAskQuestion)
[![](https://cloud.githubusercontent.com/assets/2777660/22814959/c51cbe72-ef92-11e6-81cc-32b657b285d5.png)](https://github.com/ossrs/srs/wiki/v1_CN_Contact#wechat)

When blocked by question, please:

1. Read [How To Ask Questions The Smart Way](http://www.catb.org/~esr/faqs/smart-questions.html)
1. First, read the bellow [FAQs](#faq).
1. Second, search with the [issues][issues].
1. Third, read relative [wiki][wiki].
1. Forth, ask some guys in wechat[group] group.
1. Finally, file an [issues][new], please follow the [rules](#file-issue).

## FAQ

First FAQs:

* Why my SRS has so many problems? Such as crash or bad performance? Please use release branches, for example, [1.0](https://github.com/ossrs/srs/tree/1.0release) or [2.0](https://github.com/ossrs/srs/tree/2.0release), never use develop branch.
* How to support VOD? Realtime messages? HTTPS? Timeshift? P2P? All these features wouldn't be supported, it's not our goal.

Others:

* Why OBS publish to SRS failed for empty stream? Read [#796](https://github.com/ossrs/srs/issues/796)
* How to config SRS to support HTTPS? Or, HTTPS-FLV? Read [#792](https://github.com/ossrs/srs/issues/792)
* How to build? The hardware required? The os required? Read [Build](v2_EN_Build)
* Why publish/play failed when SRS start ok? Maybe you should disable selinux and stop iptables: [Build](v2_EN_Build)
* How to use the cluster: [Cluster](v1_Cluster)
* The performance benchmark: [Performance](v1_EN_Performance)
* What is the license of SRS? Why MIT? Please see: [License](https://github.com/ossrs/srs/blob/develop/LICENSE)
* How to run the demo pages of SRS: [Demo](v1_EN_SampleDemo)
* The authors and contributors: [Readme](https://github.com/ossrs/srs/tree/2.0release#authors)
* The architecture of SRS: [Readme](https://github.com/ossrs/srs/tree/2.0release#architecture)
* The key features of SRS: [Readme](https://github.com/ossrs/srs/tree/2.0release#summary)
* The releases of SRS: [Readme](https://github.com/ossrs/srs/tree/2.0release#releases)
* Comparaton to other servers: [Compare](https://github.com/ossrs/srs/tree/2.0release#compare) and [Product](v1_EN_Compare).
* The history and change logs of SRS: [Readme](https://github.com/ossrs/srs/tree/develop#change-logs)
* Who are using SRS? What's the applications? How to deploy in CDN? How to deploy origin to delivery to multiple CDNs? Read [Applications](v1_EN_Sample).

File new bug when you still have questions, please follow the following bug template.

## File Issue

Please file bug with following description:
* Issue: the descrpition of your issue.
* Environment: os(32/64bits, version), server deploy architecture.
* StreamFlow: encoder info, how to publish to SRS, player how to play.
* SRS version: the version of SRS, you can get it by command `./objs/srs -v`
* Encoder: what is the detail info of encoder, the arguments of command line.
* SRS config: the config of SRS which you are using.
* SRS log: the detail log of SRS.
* Replay step: the description to replay the bug.

Winlin 2014.10

[wiki]: https://github.com/ossrs/srs/wiki/Home
[issues]: https://github.com/ossrs/srs/issues?q=
[group]: https://github.com/ossrs/srs/wiki/v1_EN_Contact
[new]: https://github.com/ossrs/srs/issues/new
