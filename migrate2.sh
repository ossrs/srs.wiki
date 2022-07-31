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
#Home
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
#home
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

# shellcheck disable=SC2045
for target in $(ls *.conf); do
  for ((i=0; i<${#files[@]}; i++)); do
    file=${files[$i]};
    file2=${files2[$i]};
    for prefix in v1_CN v1_EN v2_CN v2_EN v3_CN v3_EN v4_CN v4_EN v5_CN v5_EN; do
      echo "Handle target=$target prefix=$prefix file=$file file2=$file2"
      echo $prefix| grep -q CN; if [[ $? -eq 0 ]]; then
        sed -i '' "s|see https://github.com/ossrs/srs/wiki/${prefix}_${file}|see https://ossrs.net/lts/zh-cn/docs/v4/doc/${file2}|g" $target
      else
        sed -i '' "s|see https://github.com/ossrs/srs/wiki/${prefix}_${file}|see https://ossrs.io/lts/en-us/docs/v4/doc/${file2}|g" $target
      fi
    done
  done
done

for target in $(find . -follow -name *.md); do
  for ((i=0; i<${#files[@]}; i++)); do
    file=${files[$i]};
    file2=${files2[$i]};
    for prefix in v1_CN v1_EN v2_CN v2_EN v3_CN v3_EN v4_CN v4_EN v5_CN v5_EN; do
      echo "Handle target=$target prefix=$prefix file=$file file2=$file2"
      echo $prefix| grep -q CN; if [[ $? -eq 0 ]]; then
        sed -i '' "s|see https://github.com/ossrs/srs/wiki/${prefix}_${file}|see https://ossrs.net/lts/zh-cn/docs/v4/doc/${file2}|g" $target
      else
        sed -i '' "s|see https://github.com/ossrs/srs/wiki/${prefix}_${file}|see https://ossrs.io/lts/en-us/docs/v4/doc/${file2}|g" $target
      fi
    done
  done
done

for target in $(find . -follow -name *.md); do
  for ((i=0; i<${#files[@]}; i++)); do
    file=${files[$i]};
    file2=${files2[$i]};
    for prefix in v1_CN v1_EN v2_CN v2_EN v3_CN v3_EN v4_CN v4_EN v5_CN v5_EN; do
      echo "Handle target=$target prefix=$prefix file=$file file2=$file2"
      echo $prefix| grep -q CN; if [[ $? -eq 0 ]]; then
        sed -i '' "s|see https://github.com/ossrs/srs/wiki/${prefix}_${file}|see https://ossrs.net/lts/zh-cn/docs/v4/doc/${file2}|g" $target
      else
        sed -i '' "s|see https://github.com/ossrs/srs/wiki/${prefix}_${file}|see https://ossrs.io/lts/en-us/docs/v4/doc/${file2}|g" $target
      fi
    done
  done
done

