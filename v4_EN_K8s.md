**[HOME](Home) > [EN](v4_EN_Home) > [K8s](#)**

# K8s

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v4_EN_K8s)
[![](https://cloud.githubusercontent.com/assets/2777660/22814959/c51cbe72-ef92-11e6-81cc-32b657b285d5.png)](https://github.com/ossrs/srs/wiki/v1_CN_Contact#wechat)

Why should you use [k8s](https://docs.kubernetes.io/docs/concepts/overview/what-is-kubernetes) to build your SRS cluster?

* Simple: It's really simple and convenient, let's figure it out by [QuickStart](v4_EN_K8s#quick-start).
* Declarative deployment: We need a SRS cluster and it's always there, without starting and migrating service and watchdog.
* XXX: Coming soon...

This tutorial shows how to build SRS cluster for various scenarios in [ACK(AlibabaCloud Container Service for Kubernetes)](https://www.alibabacloud.com/product/kubernetes).

1. [Quick Start](v4_EN_K8s#quick-start): Deployment a SRS origin server in ACK.
1. [SRS Shares Volume with Nginx](v4_EN_K8s#srs-shares-volume-with-nginx): SRS delivers RTMP/HTTP-FLV and transmuxes HLS to a volume, which sharing with Nginx to deliver HLS.
1. [Create K8s Cluster in ACK](v4_EN_K8s#create-k8s-in-ack): Create your own k8s cluster in ACK.

## Quick Start

Assumes you have access to a k8s cluster, you can easily create one in [Aliyun](v4_EN_K8s#create-k8s-in-ack), say the following command should succeed:

```bash
kubectl cluster-info
```

And you should get an IP(always SLB with EIP) from [AlibabaCloud](https://www.alibabacloud.com) to provide service, bellow is mine:

* [SLB](https://www.alibabacloud.com/product/server-load-balancer) ID: `lb-2xxyfvpao868wzfvcmx7b`
* [EIP](https://www.alibabacloud.com/product/eip): `28.170.32.118`

> Note: Please use your SLB ID and EIP in following examples.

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
  annotations:
    service.beta.kubernetes.io/alicloud-loadbalancer-address-type: intranet
    service.beta.kubernetes.io/alicloud-loadbalancer-force-override-listeners: "true"
    service.beta.kubernetes.io/alicloud-loadbalancer-id: lb-2xxyfvpao868wzfvcmx7b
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

> Note: Please use your SLB ID to replace `lb-2xxyfvpao868wzfvcmx7b`.

**Step 3:** Done, you could play with SRS now:

* Publish RTMP to `rtmp://28.170.32.118/live/livestream`
* Play RTMP from [rtmp://28.170.32.118/live/livestream](http://ossrs.net/players/srs_player.html?app=live&stream=livestream&server=28.170.32.118&port=1935&autostart=true&vhost=28.170.32.118)
* Play HTTP-FLV from [http://28.170.32.118:8080/live/livestream.flv](http://ossrs.net/players/srs_player.html?app=live&stream=livestream.flv&server=28.170.32.118&port=8080&autostart=true&vhost=28.170.32.118&schema=http)
* Play HLS from [http://28.170.32.118:8080/live/livestream.m3u8](http://ossrs.net/players/srs_player.html?app=live&stream=livestream.m3u8&server=28.170.32.118&port=8080&autostart=true&vhost=28.170.32.118&schema=http)

> Note: Please use your IP to replace `28.170.32.118`.

## SRS Shares Volume with Nginx

Coming soon...

## Create K8s in ACK

Coming soon...

Winlin 2020.02
