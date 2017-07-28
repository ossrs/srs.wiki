License Mixing

SRS used some third party libraries, which are distributed using their own licenses.
This wiki describes the licenses about SRS and related libraries.

I am not a lawyer and this is not legal advice!

## SRS

SRS uses [MIT](https://github.com/ossrs/srs/blob/develop/LICENSE) license that is very liberal.

## State Threads

[ST(State Threads)](https://github.com/ossrs/state-threads) forks from [SourceForge](https://sourceforge.net/projects/state-threads/) and SRS uses the [patched ST](https://github.com/ossrs/state-threads/tree/srs). ST uses [GPLv2](https://github.com/ossrs/state-threads/blob/st-1.9/public.h#L25) or [MPL](https://github.com/ossrs/state-threads/blob/st-1.9/public.h#L2), MPL is fine to be used in commercial products, read [#907](https://github.com/ossrs/srs/issues/907).

## OpenSSL

(May be used for SSL/TLS support) Uses an Original BSD-style license with an announcement clause that makes it "incompatible" with GPL. You are not allowed to ship binaries that link with OpenSSL that includes GPL code (unless that specific GPL code includes an exception for OpenSSL - a habit that is growing more and more common). If OpenSSL's licensing is a problem for you, consider using another TLS library.

> Remark: SRS can use system ssl library such as `libssl.so` and `libcrypto.so`, read `./configure --use-sys-ssl`.

## http-parser

Uses [2-clause BSD-like license](http://nginx.org/LICENSE) of NGINX for [http-parser](https://github.com/nodejs/http-parser).

## JSON

**SRS2**

[NXJSON](https://bitbucket.org/yarosla/nxjson) uses [LGPL](https://bitbucket.org/yarosla/nxjson/src/afaf7f999a95ed68620d11073291dc82df792627/nxjson.h?at=default&fileviewer=file-view-default#nxjson.h-16) LICENSE.

SRS2 depends on NXJSON. SRS3 replace NXJSON with [json-parser](https://github.com/ossrs/srs/issues/904) which uses BSD license.

**SRS3+**

The JSON library [json-parser](https://github.com/udp/json-parser) uses [BSD 2-clause "Simplified" License](https://github.com/udp/json-parser/blob/master/LICENSE).

SRS3+ use json-parser, read [#904](https://github.com/ossrs/srs/issues/904).

## Utility

SRS fork FFMPEG process to transcode or ingest, however user can use other encoder in config.

**SRS2**

SRS2 uses the following functions, which will be replaced in SRS3+:

1. `srs_av_base64_decode`: For RTSP to parse the base64 by FFMPEG.
1. `srs_crc32_mpegts`: For TS to build the crc32 checksum by FFMPEG.
1. `srs_crc32_ieee`: For kafka to build the crc32 checksum.

Please read [#917](https://github.com/ossrs/srs/issues/917).

