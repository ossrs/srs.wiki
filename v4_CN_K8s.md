**[HOME](Home) > [CN](v4_CN_Home) > [K8s](#)**

# K8s

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v4_CN_K8s)
[![](https://cloud.githubusercontent.com/assets/2777660/22814959/c51cbe72-ef92-11e6-81cc-32b657b285d5.png)](https://github.com/ossrs/srs/wiki/v1_CN_Contact#wechat)

为何要用[k8s](https://docs.kubernetes.io/zh/docs/concepts/overview/what-is-kubernetes)部署SRS集群？

* Simple(简单有效): 这玩意儿真的非常简单便捷，谈笑间强撸灰飞湮灭，不信一起来看[QuickStart](v4_CN_K8s#quick-start).
* Declarative deployment(声明式部署)：只需要根据业务量声明需要多少个SRS，不用启动服务和看门狗，也不用机器故障时一顿操作猛如虎的迁移和更新。
* XXX: Coming soon...

本文介绍了，在不同的业务场景下，如何使用[ACK(AlibabaCloud Container Service for Kubernetes)](https://www.alibabacloud.com/product/kubernetes)构建SRS集群。

1. [Quick Start](v4_CN_K8s#quick-start): 在ACK中部署单SRS源站服务。
1. [SRS Shares Volume with Nginx](v4_CN_K8s#srs-shares-volume-with-nginx): SRS分发RTMP/HTTP-FLV等流协议，并生成HLS切片到共享Volume，Nginx读取并分发HLS。
1. [Create K8s Cluster in ACK](v4_CN_K8s#create-k8s-in-ack): 在ACK创建你的K8s集群。

## Quick Start

假设你有一个k8s集群，如果没有可以从[阿里云ACK](v4_CN_K8s#create-k8s-in-ack)轻松创建，执行下面的命令应该是成功的：

```bash
kubectl cluster-info
```

你还需要一个公网IP（一般是SLB绑定EIP），可以从[Aliyun](https://package-buy.aliyun.com/?planId=1018110001137801)组合购买，下面是例子中用到的：

* [SLB](https://www.aliyun.com/product/slb) ID: `lb-2xxyfvpao868wzfvcmx7b`
* [EIP](https://www.aliyun.com/product/eip): `28.170.32.118`

> 说明：购买时注意选择SLB的VPC。下面的例子中，请换成你自己的SLB ID和EIP。

我们可以快速构建一个流媒体服务，尽管只有一个SRS源站，如下图所示。

![SRS: Single Origin Server](./images/ack-srs-single-origin2.png)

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

> 注意：请将上面例子中的SLB ID，换成你自己的。

**Step 3:** 完成，你可以推拉流了：

* Publish RTMP to `rtmp://28.170.32.118/live/livestream`
* Play RTMP from [rtmp://28.170.32.118/live/livestream](http://ossrs.net/players/srs_player.html?app=live&stream=livestream&server=28.170.32.118&port=1935&autostart=true&vhost=28.170.32.118)
* Play HTTP-FLV from [http://28.170.32.118:8080/live/livestream.flv](http://ossrs.net/players/srs_player.html?app=live&stream=livestream.flv&server=28.170.32.118&port=8080&autostart=true&vhost=28.170.32.118&schema=http)
* Play HLS from [http://28.170.32.118:8080/live/livestream.m3u8](http://ossrs.net/players/srs_player.html?app=live&stream=livestream.m3u8&server=28.170.32.118&port=8080&autostart=true&vhost=28.170.32.118&schema=http)

> 注意：请将上面例子中的EIP，换成你自己的。

![ACK: SRS Done](./images/ack-srs-done.png)

## SRS Shares Volume with Nginx

假设你有一个k8s集群，还有一个公网IP（一般是SLB绑定EIP），若没有可以参考[QuickStart](v4_CN_K8s#quick-start)购买，下面是例子中用到的：

* [SLB](https://www.aliyun.com/product/slb) ID: `lb-2xxyfvpao868wzfvcmx7b`
* [EIP](https://www.aliyun.com/product/eip): `28.170.32.118`

我们可以用SRS分发RTMP和HTTP-FLV等流媒体，并生成HLS切片到共享Volume，然后Nginx读取Volume并分发HLS。当然SRS也可以直接分发HLS切片，这个场景可以用在：

* 已经有Nginx和Web服务，SRS无法使用80端口，可以选择共享Volume方式给Nginx，当然也可以配置Nginx代理特定的URL。
* SRS不支持HTTPS。Nginx可以支持HTTPS，配置Nginx支持证书后，可以将SRS生成的HLS，通过HTTPS分发。
* SRS不支持HLS的鉴权。Nginx或其他Web框架，可以在用户访问HLS文件时，实现鉴权的逻辑。
* SRS只支持HTTP/1.1部分协议。Nginx有更完善的HTTP功能，比如HTTP/2，完整的HTTP协议支持。

![ACK: SRS Done](./images/ack-srs-shares-volume-with-nginx.png)

**Step 1:** 创建一个无状态应用[k8s deployment](https://v1-14.docs.kubernetes.io/docs/concepts/workloads/controllers/deployment)，运行SRS和Nginx，HLS写入共享[Volume](https://v1-14.docs.kubernetes.io/docs/concepts/storage/volumes/#emptydir)：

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
      volumes:
      - name: cache-volume
        emptyDir: {}
      containers:
      - name: srs
        image: ossrs/srs:3
        ports:
        - containerPort: 1935
        - containerPort: 1985
        - containerPort: 8080
        volumeMounts:
        - name: cache-volume
          mountPath: /usr/local/srs/objs/nginx/html
          readOnly: false
      - name: nginx
        image: nginx
        ports:
        - containerPort: 80
        volumeMounts:
        - name: cache-volume
          mountPath: /usr/share/nginx/html
          readOnly: true
EOF
```

> 注意：Nginx的默认目录是`/usr/share/nginx/html`，若不是请改成你自己的目录。

**Step 2:** 创建一个服务[k8s service](https://v1-14.docs.kubernetes.io/docs/concepts/services-networking/service)，基于[SLB](https://www.aliyun.com/product/slb)和[EIP](https://www.aliyun.com/product/eip)提供服务：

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
  - name: srs-service-80-80
    port: 80
    protocol: TCP
    targetPort: 80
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

> 注意：请将上面例子中的SLB ID，换成你自己的。

**Step 3:** 完成，你可以推拉流了，其中HLS流可以从SRS(8080)播放，也可以从Nginx(80)播放：

* Publish RTMP to `rtmp://28.170.32.118/live/livestream`
* Play RTMP from [rtmp://28.170.32.118/live/livestream](http://ossrs.net/players/srs_player.html?app=live&stream=livestream&server=28.170.32.118&port=1935&autostart=true&vhost=28.170.32.118)
* Play HTTP-FLV from [http://28.170.32.118:8080/live/livestream.flv](http://ossrs.net/players/srs_player.html?app=live&stream=livestream.flv&server=28.170.32.118&port=8080&autostart=true&vhost=28.170.32.118&schema=http)
* Play HLS from [http://28.170.32.118:8080/live/livestream.m3u8](http://ossrs.net/players/srs_player.html?app=live&stream=livestream.m3u8&server=28.170.32.118&port=8080&autostart=true&vhost=28.170.32.118&schema=http)
* Play HLS from [http://28.170.32.118/live/livestream.m3u8](http://ossrs.net/players/srs_player.html?app=live&stream=livestream.m3u8&server=28.170.32.118&port=80&autostart=true&vhost=28.170.32.118&schema=http)

> 注意：请将上面例子中的EIP，换成你自己的。

## Create K8s in ACK

**Step 1:** [可选] 创建k8s集群用的专有网络[VPC](https://vpc.console.aliyun.com/vpc/cn-zhangjiakou/vpcs/new)和交换机。

* 专有网络，名称：`srs-k8s-vpc`，会在这个VPC创建网络资源。
* 交换机，名称：`srs-k8s-node`，创建的Node(ECS)会在这个交换机的网段中。

![ACK: Create Cluster VPC and Switch](./images/ack-create-vpc.png)

**Step 2:** [可选] 创建管理机器的密钥对[KeyPair](https://ecs-cn-zhangjiakou.console.aliyun.com/#/keyPair/region/cn-zhangjiakou/create?createType=default)。

* 密钥对名称：`srs-k8s-key`，可以设置ssh配置免密码登陆。

![ACK: Create Security Pair](./images/ack-security-pair.png)

**Step 3:** 进入[ACK](https://cs.console.aliyun.com/#/k8s/cluster/create/managed?template=managed-default)控制台，新建K8s托管集群。

* 集群名称：`srs`
* 地域：`华北3（张家口）`

![ACK: Create Cluster in Zone](./images/ack-create-zone.png)

选择专有网络和Node(ECS)的交换机，也可以点新建创建。

![ACK: Apply Cluster VPC and Switch](./images/ack-apply-vpc.png)

选择Worker实例的类型和规格、创建的台数（默认3台）、镜像、密钥对。把相关组件都选择上，尤其是ApiServer公网访问。

![ACK: Create Cluster Components](./images/ack-components.png)

点`创建集群`，就可以成功创建K8s集群了。

**Step 4:** 使用kubectl管理集群，进入[ACK](https://cs.console.aliyun.com/#/k8s/cluster)，点击集群查看基本信息。

![ACK: Setup Tool kubectl](./images/ack-kubectl.png)

配置好kubectl后，执行下面的命令应该是成功的：

```bash
kubectl cluster-info
```

接下来，就可以创建SRS集群了，参考[QuickStart](v4_CN_K8s#quick-start).

Winlin 2020.02
