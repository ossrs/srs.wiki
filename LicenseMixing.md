License Mixing

SRS used some third party libraries, which are distributed using their own licenses.
This wiki describe the licenses about SRS and related libraries.

I am not a lawyer and this is not legal advice!

## SRS

Uses [MIT](https://github.com/ossrs/srs/blob/develop/LICENSE) license that is very liberal.

## OpenSSL

(May be used for SSL/TLS support) Uses an Original BSD-style license with an announcement clause that makes it "incompatible" with GPL. You are not allowed to ship binaries that link with OpenSSL that includes GPL code (unless that specific GPL code includes an exception for OpenSSL - a habit that is growing more and more common). If OpenSSL's licensing is a problem for you, consider using another TLS library.

> Remark: SRS can use system ssl library, read `./configure --use-sys-ssl`.

## http-parser

Uses [2-clause BSD-like license](http://nginx.org/LICENSE) of NGINX for [http-parser](https://github.com/nodejs/http-parser).

## NXJSON

Uses LGPL LICENSE.