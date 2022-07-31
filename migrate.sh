files=(
Build
ClientSDK
#Compare
#Contact
DRM
DVR
DeliveryHDS
DeliveryHLS
DeliveryHttpStream
DeliveryRTMP
#DeliveryMethod
#Docs
Edge
FFMPEG
#Features
FlvVodStream
Forward
GPERF
GPROF
Git
HTTPApi
HTTPCallback
HTTPServer
Home
#HowToAskQuestion
IDE
Ingest
K8S
LinuxService
LogRotate
LowLatency
NgExec
NginxForHLS
OriginCluster
Perf
Performance
#Product
REUSEPORT
RTMP-ATC
RTMP.PK.HTTP
RTMPHandshake
RaspberryPi
Reload
RtmpUrlVhost
SRTCodec
SRTParams
SRTURL
#SRTWiki
Sample
SampleARM
SampleDASH
#SampleDemo
SampleFFMPEG
SampleForward
SampleHLS
SampleHTTP
SampleHlsCluster
SampleHttpFlv
SampleHttpFlvCluster
SampleIngest
SampleOriginCluster
SampleRTMP
SampleRTMPCluster
SampleRealtime
SampleSRT
SampleTranscode2HLS
Security
#Setup
Snapshot
SpecialControl
#SrsLibrtmp
SrsLinuxArm
SrsLog
Streamer
TimeJitter
WebRTC
WindowsSRS
hevc
)

files2=(
install
client-sdk
#compare
#contact
drm
dvr
delivery-hds
delivery-hls
delivery-http-flv
delivery-rtmp
#delivery-method
#docs
edge
ffmpeg
#features
flv-vod-stream
forward
gperf
gprof
git
http-api
http-callback
http-server
introduction
#how-to-ask-question
ide
ingest
k8s
service
log-rotate
low-latency
nginx-exec
nginx-for-hls
origin-cluster
perf
performance
#product
reuse-port
rtmp-atc
rtmp-pk-http
rtmp-handshake
raspberrypi
reload
rtmp-url-vhost
srt-codec
srt-params
srt-url
#srt-wiki
sample
sample-arm
sample-dash
#sample-demo
sample-ffmpeg
sample-forward
sample-hls
sample-http
sample-hls-cluster
sample-http-flv
sample-http-flv-cluster
sample-ingest
sample-origin-cluster
sample-rtmp
sample-rtmp-cluster
sample-realtime
sample-srt
sample-transcode-to-hls
security
#setup
snapshot
special-control
#srs-librtmp
arm
log
streamer
time-jitter
webrtc
windows
hevc
)

ret=0
for ((i=0; i<${#files[@]}; i++)); do
  file=${files[$i]};
  file2=${files2[$i]};
  if [[ ! -f ~/git/srs-docs/for-writers/doc-zh-4.0/doc/${file2}.md ]]; then
    echo "Missing file ${file2} at ~/git/srs-docs/for-writers/doc-zh-4.0/doc/${file2}.md"
    ret=1
  fi
  if [[ ! -f ~/git/srs-docs/for-writers/doc-zh-5.0/doc/${file2}.md ]]; then
    echo "Missing file ${file2} at ~/git/srs-docs/for-writers/doc-zh-5.0/doc/${file2}.md"
    ret=1
  fi
  if [[ ! -f ~/git/srs-docs/for-writers/doc-en-5.0/doc/${file2}.md ]]; then
    echo "Missing file ${file2} at ~/git/srs-docs/for-writers/doc-en-5.0/doc/${file2}.md"
    ret=1
  fi
done
if [[ $ret -ne 0 ]]; then exit $ret; fi

for ((i=0; i<${#files[@]}; i++)); do
  file=${files[$i]};
  file2=${files2[$i]};
  for prefix in v4_CN v4_EN v5_CN v5_EN; do
    if [[ ! -f migrate_${prefix}_${file2}.md && -f ${prefix}_${file}.md ]]; then
      echo "Create ${file2} for ${file} with prefix migrate_${prefix}_"
      mv ${prefix}_${file}.md migrate_${prefix}_${file2}.md
    fi

    echo "Rebuild ${prefix}_${file}.md"
    echo $prefix| grep -q CN; if [[ $? -eq 0 ]]; then
      cat << END > ${prefix}_${file}.md
文档已经迁移到了新官网：[ossrs.net](https://ossrs.net/lts/zh-cn/docs/v4/doc/${file2})

> Note: GitHub将不再继续更新，也不会改正错误，当如果你希望继续访问GitHub文档，请点[这里](migrate_${prefix}_${file2})
END
    else
      cat << END > ${prefix}_${file}.md
Wiki already migrated to [ossrs.io](https://ossrs.io/lts/en-us/docs/v4/doc/${file2})

> Note: The page in GitHub won't be updated, however, you can view it at [here](migrate_${prefix}_${file2})
END
    fi
  done

done
if [[ $ret -ne 0 ]]; then exit $ret; fi

