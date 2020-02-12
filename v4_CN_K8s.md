**[HOME](Home) > [CN](v4_CN_Home) > [K8s](#)**

# K8s

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v4_CN_K8s)
[![](https://cloud.githubusercontent.com/assets/2777660/22814959/c51cbe72-ef92-11e6-81cc-32b657b285d5.png)](https://github.com/ossrs/srs/wiki/v1_CN_Contact#wechat)

为何要用[k8s](https://docs.kubernetes.io/zh/docs/concepts/overview/what-is-kubernetes)部署SRS集群？

* Simple: 这玩意儿真的非常简单便捷，谈笑间强撸灰飞湮灭，不信一起来看[QuickStart](v4_CN_K8s#quick-start).
* XXX: Comming soon...

## Quick Start

假设你有一个k8s集群，如果没有可以从[阿里云ACK](v4_EN_K8s#create-k8s-in-ack)轻松创建，执行下面的命令应该是成功的：

```bash
kubectl cluster-info
```

你还需要一个公网IP（一般是SLB绑定EIP），可以从[Aliyun](https://www.aliyun.com)购买，下面是例子中用到的：

* [SLB](https://www.aliyun.com/product/slb) ID: `lb-2zetmjpao868s9yzvr5ld`
* [EIP](https://www.aliyun.com/product/eip): `39.107.238.185`

> 说明：下面的例子中，请换成你自己的SLB ID和EIP。

**Step 1:** 创建一个无状态应用[k8s deployment](https://v1-14.docs.kubernetes.io/docs/concepts/workloads/controllers/deployment)，运行SRS源站服务器：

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

**Step 2:** 创建一个服务[k8s service](https://v1-14.docs.kubernetes.io/docs/concepts/services-networking/service)，基于[SLB](https://www.aliyun.com/product/slb)和[EIP](https://www.aliyun.com/product/eip)提供服务：

```bash
cat <<EOF | kubectl apply -f -
apiVersion: v1
kind: Service
metadata:
  annotations:
    service.beta.kubernetes.io/alicloud-loadbalancer-address-type: intranet
    service.beta.kubernetes.io/alicloud-loadbalancer-force-override-listeners: "true"
    service.beta.kubernetes.io/alicloud-loadbalancer-id: lb-2zetmjpao868s9yzvr5ld
  name: srs-service
  namespace: default
spec:
  type: LoadBalancer
  selector:
    app: srs
  ports:
  - name: srs-service-1935-1935
    nodePort: 32559
    port: 1935
    protocol: TCP
    targetPort: 1935
  - name: srs-service-1985-1985
    nodePort: 31026
    port: 1985
    protocol: TCP
    targetPort: 1985
  - name: srs-service-8080-8080
    nodePort: 31994
    port: 8080
    protocol: TCP
    targetPort: 8080
EOF
```

> 注意：请将上面例子中的SLB ID，换成你自己的。

**Step 3:** 完成，你可以推拉流了：

* Publish RTMP to `rtmp://39.107.238.185/live/livestream`
* Play RTMP from [rtmp://39.107.238.185/live/livestream](http://ossrs.net/players/srs_player.html?app=live&stream=livestream&server=39.107.238.185&port=1935&autostart=true&vhost=39.107.238.185)
* Play HTTP-FLV from [http://39.107.238.185:8080/live/livestream.flv](http://ossrs.net/players/srs_player.html?app=live&stream=livestream.flv&server=39.107.238.185&port=8080&autostart=true&vhost=39.107.238.185&schema=http)
* Play HLS from [http://39.107.238.185:8080/live/livestream.flv](http://ossrs.net/players/srs_player.html?app=live&stream=livestream.m3u8&server=39.107.238.185&port=8080&autostart=true&vhost=39.107.238.185&schema=http)

> 注意：请将上面例子中的EIP，换成你自己的。

## Create K8s in ACK

Comming soon...
