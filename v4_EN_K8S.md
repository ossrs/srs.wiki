**[HOME](Home) > [EN](v4_EN_Home) > [K8S](#)**

# K8S

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v4_EN_K8S)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/wechat-badge4.svg)](Contact#wechat)
[![](https://gitee.com/winlinvip/srs-wiki/raw/master/images/srs-faq.svg)](https://github.com/ossrs/srs/issues/2716)

> Cloud+Docker+K8S enable everyone to build live video streaming cluster and service.

Why should you use [k8s](https://docs.kubernetes.io/docs/concepts/overview/what-is-kubernetes) to build your SRS cluster?

* Simple: It's really simple and convenient, let's figure it out by [QuickStart](#quick-start).
* Declarative deployment: We declare a desired SRS cluster and it'll always be there, without starting and migrating service, watchdog and SLB configuration.
* Expand easily: K8S allows you to expand infrastructure automatically, and you can expand your business cluster easily by change the number of Pods.
* Rolling Update: K8S allows deployment update, rollback and gray release with zero downtime.
* XXX: Coming soon...

This tutorial highlights how to build SRS cluster for a variety of scenarios in [ACK(AlibabaCloud Container Service for Kubernetes)](https://www.alibabacloud.com/product/kubernetes).

1. [Quick Start](#quick-start): Deployment a SRS origin server in ACK.
1. [SRS Shares Volume with Nginx](#srs-shares-volume-with-nginx): SRS is able to deliver simple HTTP content, or work with Nginx, SRS delivers RTMP/HTTP-FLV and write HLS to a share volume, then Nginx reads and delivers HLS.
1. [SRS Edge Cluster for High Concurrency Streaming](#srs-edge-cluster-with-slb): SRS edge cluster, which is configured and updated automatically, to provide services for huge players.
1. [SRS Origin Cluster for a Large Number of Streams](#srs-origin-cluster-for-a-large-number-of-streams): SRS origin cluster is designed to serve a large number of streams.
1. [SRS Cluster Update, Rollback, Gray Release with Zero Downtime](#srs-cluster-update-rollback-gray-release-with-zero-downtime): K8S allows deployment update, rollback and gray release with zero downtime.
1. [Useful Tips](#useful-tips)
    1. [Create K8S Cluster in ACK](#create-k8s-cluster-in-ack): Create your own k8s cluster in ACK.
    1. [Publish Demo Streams to SRS](#publish-demo-streams-to-srs): Publish the demo streams to SRS.
    1. [Cleanup For DVR/HLS Temporary Files](#cleanup-for-dvrhls-temporary-files): Remove the temporary files for DVR/HLS.
    1. [Use One SLB and EIP for All Streaming Service](#use-one-slb-and-eip-for-all-streaming-service): Use one SLB for RTMP/HTTP-FLV/HLS streaming service.
    1. [Build SRS Origin Cluster as Deployment](#build-srs-origin-cluster-as-deployment): Rather than StatefulSet, we can also use deployment to build Origin Cluster.
    1. [Managing Compute Resources for Containers](#managing-compute-resources-for-containers): Resource requests and limits, and how pods requests are scheduled and limits are run.
    1. [Auto Reload by Inotify](#auto-reload-by-inotify): SRS supports auto reload by inotify watching ConfigMap changes.

## Quick Start

Assumes you have access to a k8s cluster, you can easily create one in [Aliyun](#create-k8s-in-ack), say the following command should succeed:

```bash
kubectl cluster-info
```

Let's take a look at a single SRS origin server in k8s.

![SRS: Single Origin Server](./images/ack-srs-single-origin2.png)

**Step 1:** Create a [k8s deployment](https://v1-14.docs.kubernetes.io/docs/concepts/workloads/controllers/deployment) for SRS origin server:

```bash
cat <<EOF | kubectl apply -f -
apiVersion: apps/v1
kind: Deployment
metadata:
  name: srs-deployment
  labels:
    app: srs
spec:
  replicas: 1
  selector:
    matchLabels:
      app: srs
  template:
    metadata:
      labels:
        app: srs
    spec:
      containers:
      - name: srs
        image: ossrs/srs:3
        ports:
        - containerPort: 1935
        - containerPort: 1985
        - containerPort: 8080
EOF
```

**Step 2:** Create a [k8s service](https://v1-14.docs.kubernetes.io/docs/concepts/services-networking/service) which exposing live video streaming service by [SLB](https://www.alibabacloud.com/product/server-load-balancer) with [EIP](https://www.alibabacloud.com/product/eip):

```bash
cat <<EOF | kubectl apply -f -
apiVersion: v1
kind: Service
metadata:
  name: srs-service
spec:
  type: LoadBalancer
  selector:
    app: srs
  ports:
  - name: srs-service-1935-1935
    port: 1935
    protocol: TCP
    targetPort: 1935
  - name: srs-service-1985-1985
    port: 1985
    protocol: TCP
    targetPort: 1985
  - name: srs-service-8080-8080
    port: 8080
    protocol: TCP
    targetPort: 8080
EOF
```

Here we create SLB and EIP automatically, you can also buy from [AlibabaCloud](https://www.alibabacloud.com) to provide service, for example:

* [SLB](https://www.alibabacloud.com/product/server-load-balancer) ID: `lb-2xxyfvpao868wzfvcmx7b`
* [EIP](https://www.alibabacloud.com/product/eip): `28.170.32.118`

Then you can use your intranet SLB:

```
metadata:
  annotations:
    service.beta.kubernetes.io/alicloud-loadbalancer-address-type: intranet
    service.beta.kubernetes.io/alicloud-loadbalancer-force-override-listeners: "true"
    service.beta.kubernetes.io/alicloud-loadbalancer-id: lb-2xxyfvpao868wzfvcmx7b
```

> Remark: The SLB should be in the same VPC with your K8S cluster.

**Step 3:** Done, you could get the EIP and play with SRS now.

Please use `kubectl get svc/srs-service` to get the EIP:

```
NAME          TYPE           CLUSTER-IP      EXTERNAL-IP
srs-service   LoadBalancer   172.21.12.131   28.170.32.118
```

Then you can publish and play with `28.170.32.118`:

* Publish RTMP to `rtmp://28.170.32.118/live/livestream`
* Play RTMP from [rtmp://28.170.32.118/live/livestream](http://ossrs.net/players/srs_player.html?app=live&stream=livestream&server=28.170.32.118&port=1935&autostart=true&vhost=28.170.32.118)
* Play HTTP-FLV from [http://28.170.32.118:8080/live/livestream.flv](http://ossrs.net/players/srs_player.html?app=live&stream=livestream.flv&server=28.170.32.118&port=8080&autostart=true&vhost=28.170.32.118&schema=http)
* Play HLS from [http://28.170.32.118:8080/live/livestream.m3u8](http://ossrs.net/players/srs_player.html?app=live&stream=livestream.m3u8&server=28.170.32.118&port=8080&autostart=true&vhost=28.170.32.118&schema=http)

![ACK: SRS Done](./images/ack-srs-done.png)

## SRS Shares Volume with Nginx

Coming soon...

## SRS Edge Cluster for High Concurrency Streaming

Coming soon...

## SRS Origin Cluster for a Large Number of Streams

Coming soon...

## SRS Cluster Update, Rollback, Gray Release with Zero Downtime

Coming soon...

## Useful Tips

There are some useful tips for you.

1. [Create K8S Cluster in ACK](#create-k8s-cluster-in-ack): Create your own k8s cluster in ACK.
1. [Publish Demo Streams to SRS](#publish-demo-streams-to-srs): Publish the demo streams to SRS.
1. [Use One SLB and EIP for All Streaming Service](#use-one-slb-and-eip-for-all-streaming-service): Use one SLB for RTMP/HTTP-FLV/HLS streaming service.
1. [Build SRS Origin Cluster as Deployment](#build-srs-origin-cluster-as-deployment): Rather than StatefulSet, we can also use deployment to build Origin Cluster.
1. [Managing Compute Resources for Containers](#managing-compute-resources-for-containers): Resource requests and limits, and how pods requests are scheduled and limits are run.
1. [Auto Reload by Inotify](#auto-reload-by-inotify): SRS supports auto reload by inotify watching ConfigMap changes.

### Create K8S Cluster in ACK

Coming soon...

### Publish Demo Streams to SRS

Coming soon...

### Use One SLB for All Streaming Service

Coming soon...

### Build SRS Origin Cluster as Deployment

Coming soon...

### Managing Compute Resources for Containers

Coming soon...

### Auto Reload by Inotify

Coming soon...

Winlin 2020.02
