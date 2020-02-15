**[HOME](Home) > [CN](v4_CN_Home) > [K8s](#)**

# K8s

![](http://ossrs.net/gif/v1/sls.gif?site=github.com&path=/wiki/v4_CN_K8s)
[![](https://cloud.githubusercontent.com/assets/2777660/22814959/c51cbe72-ef92-11e6-81cc-32b657b285d5.png)](https://github.com/ossrs/srs/wiki/v1_CN_Contact#wechat)

> 流媒体服务和流媒体服务器的关键差异是什么？高效的运维能力是其中极其关键的差异之一，云计算+Docker+K8s让开源项目也能拥有这种能力，让每个人都能具备互联网流媒体服务能力，正如：旧时王谢堂前燕，飞入寻常百姓家！

为何要用[k8s](https://docs.kubernetes.io/zh/docs/concepts/overview/what-is-kubernetes)部署SRS集群？

* Simple(简单有效): 这玩意儿真的非常简单便捷，羽扇纶巾，谈笑间强撸灰飞湮灭，不信一起来看[QuickStart](v4_CN_K8s#quick-start).
* Declarative deployment(声明式部署)：只需要根据业务量声明需要多少个SRS，自动配置和更新SLB，不用启动服务和看门狗，也不用机器故障时一顿操作猛如虎的迁移和更新。
* Expand easily(扩容很容易): K8s可以自动扩容底层基础设施，例如[Aliyun ESS](https://essnew.console.aliyun.com/)可以设置扩容策略，而业务集群(比如SRS Edge Cluster)也可以很容易通过修改Pod数量(或设置扩容策略)实现扩容。
* XXX: Coming soon...

本文介绍了，在不同的业务场景下，如何使用[ACK(AlibabaCloud Container Service for Kubernetes)](https://www.alibabacloud.com/product/kubernetes)构建SRS集群。

1. [Quick Start](v4_CN_K8s#quick-start): 在ACK中部署单SRS源站服务。
1. [Create K8s Cluster in ACK](v4_CN_K8s#create-k8s-in-ack): 在ACK创建你的K8s集群。
1. [SRS Shares Volume with Nginx](v4_CN_K8s#srs-shares-volume-with-nginx): SRS能分发简单的HTTP，也能和Nginx配合工作，比如：SRS分发RTMP/HTTP-FLV等流协议，并生成HLS切片到共享Volume，Nginx读取并分发HLS。
1. [SRS Edge Cluster for High Concurrency Streaming](v4_CN_K8s#srs-edge-cluster-for-high-concurrency-streaming): SRS边缘集群，支持高并发流媒体播放，在SLB下自动扩容和更新。
1. XXX: Coming soon...

## Quick Start

假设你有一个k8s集群，如果没有可以从[阿里云ACK](v4_CN_K8s#create-k8s-in-ack)轻松创建，执行下面的命令应该是成功的：

```bash
kubectl cluster-info
```

我们可以快速构建一个流媒体服务，尽管只有一个SRS源站，如下图所示。

![SRS: Single Origin Server](./images/ack-srs-single-origin2.png)

在这个场景下，对比K8s和传统使用方式的差异：

| 对比 | ECS | K8s | 说明 |
| --- |  ---    |   ---   |  ---  |
| 申请ECS | 手动 | 自动 | 部署时，ECS需要手动申请，K8s自动申请 |
| 安装包 | 脚本 | 镜像 | Docker方式更优，版本管理，可Cache |
| 看门狗 | 手动 | 自动 | SRS异常退出由看门狗重新拉起，非K8s需要手动安装，<br/>K8s自动管理和拉起服务 |
| 更换ECS | 手动 | 自动 | ECS更换时，非K8s需要手动申请，修改SLB，安装服务，<br/>K8s自动迁移服务，更新SLB配置监听和保活等 |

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
        imagePullPolicy: IfNotPresent
        ports:
        - containerPort: 1935
        - containerPort: 1985
        - containerPort: 8080
EOF
```

**Step 2:** 创建一个服务[k8s service](https://v1-14.docs.kubernetes.io/docs/concepts/services-networking/service)，自动创建[SLB](https://www.aliyun.com/product/slb)和[EIP](https://www.aliyun.com/product/eip)，对外提供流媒体服务：

```bash
cat <<EOF | kubectl apply -f -
apiVersion: v1
kind: Service
metadata:
  name: srs-origin-service
spec:
  type: LoadBalancer
  selector:
    app: srs
  ports:
  - name: srs-origin-service-1935-1935
    port: 1935
    protocol: TCP
    targetPort: 1935
  - name: srs-origin-service-1985-1985
    port: 1985
    protocol: TCP
    targetPort: 1985
  - name: srs-origin-service-8080-8080
    port: 8080
    protocol: TCP
    targetPort: 8080
EOF
```

<a name="ack-srs-buy-slb-eip"></a>

这里我们配置的是自动创建SLB和EIP，你也可以选择从[Aliyun](https://package-buy.aliyun.com/?planId=1018110001137801)组合购买，比如：

* [SLB](https://www.aliyun.com/product/slb) ID: `lb-2zetmjpao868s9yzvr5ld`
* [EIP](https://www.aliyun.com/product/eip): `28.170.32.118`

然后可以在创建服务时，指定你自己购买的内网SLB：

```
metadata:
  annotations:
    service.beta.kubernetes.io/alicloud-loadbalancer-address-type: intranet
    service.beta.kubernetes.io/alicloud-loadbalancer-force-override-listeners: "true"
    service.beta.kubernetes.io/alicloud-loadbalancer-id: lb-2zetmjpao868s9yzvr5ld
```

> Note：购买时注意选择SLB的VPC，要和K8s集群在一个VPC下面。

> Note：关于SLB的更多配置，比如保活、计费、证书等等，可以参考[SLB for K8s Service](https://help.aliyun.com/document_detail/86531.html#title-0ok-mot-kuj)。

**Step 3:** 大功告成。查询服务的EIP地址，你就可以推拉流了。

执行命令`kubectl get svc/srs-origin-service`，可以查看服务的ExternalIP，也就是公网IP：

```
NAME          TYPE           CLUSTER-IP      EXTERNAL-IP
srs-origin-service   LoadBalancer   172.21.12.131   28.170.32.118
```

例子中的IP是`28.170.32.118`，就可以推流到这个公网IP地址，也可以从这个地址播放：

* Publish RTMP to `rtmp://28.170.32.118/live/livestream` or [to origin](v4_CN_K8s#ack-srs-publish-demo-stream-to-origin).
* Play RTMP from [rtmp://28.170.32.118/live/livestream](http://ossrs.net/players/srs_player.html?app=live&stream=livestream&server=28.170.32.118&port=1935&autostart=true&vhost=28.170.32.118)
* Play HTTP-FLV from [http://28.170.32.118:8080/live/livestream.flv](http://ossrs.net/players/srs_player.html?app=live&stream=livestream.flv&server=28.170.32.118&port=8080&autostart=true&vhost=28.170.32.118&schema=http)
* Play HLS from [http://28.170.32.118:8080/live/livestream.m3u8](http://ossrs.net/players/srs_player.html?app=live&stream=livestream.m3u8&server=28.170.32.118&port=8080&autostart=true&vhost=28.170.32.118&schema=http)

![ACK: SRS Done](./images/ack-srs-done.png)

<a name="ack-srs-publish-demo-stream-to-origin"></a>

为了演示用，若存在源站服务`srs-origin-service`，也可以创建一个无状态应用[k8s deployment](https://v1-14.docs.kubernetes.io/docs/concepts/workloads/controllers/deployment)，推流到SRS源站：

```bash
cat <<EOF | kubectl apply -f -
apiVersion: apps/v1
kind: Deployment
metadata:
  name: srs-livestream-deployment
  labels:
    app: srs-livestream
spec:
  replicas: 1
  selector:
    matchLabels:
      app: srs-livestream
  template:
    metadata:
      labels:
        app: srs-livestream
    spec:
      containers:
      - name: encoder
        image: ossrs/srs:encoder
        imagePullPolicy: IfNotPresent
        command: ["/bin/sh"]
        args:
        - "-c"
        - >
          while true; do
            ffmpeg -re -i ./doc/source.200kbps.768x320.flv \
              -c copy -f flv rtmp://srs-origin-service/live/livestream;
            sleep 3;
          done
EOF
```

> Note: 可以创建多个应用推多个流，记得将推流域名改成你的嗯源站服务的名称。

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

## SRS Shares Volume with Nginx

本章描述了基于K8s，SRS如何和Nginx配合提供更丰富的HTTP服务。

我们可以用SRS分发RTMP和HTTP-FLV等流媒体，并生成HLS切片到共享Volume，然后Nginx读取Volume并分发HLS。当然SRS也可以直接分发HLS切片，之所以用Nginx，这个场景可以用在：

* 已经有Nginx和Web服务，SRS无法使用80端口，可以选择共享Volume方式给Nginx，当然也可以配置Nginx代理特定的URL。
* SRS不支持HTTPS。Nginx可以支持HTTPS，配置Nginx支持证书后，可以将SRS生成的HLS，通过HTTPS分发。
* SRS不支持HLS的鉴权。Nginx或其他Web框架，可以在用户访问HLS文件时，实现鉴权的逻辑。
* SRS只支持HTTP/1.1部分协议。Nginx有更完善的HTTP功能，比如HTTP/2，完整的HTTP协议支持。

![ACK: SRS Shares Volume with Nginx](./images/ack-srs-shares-volume-with-nginx.png)

在这个场景下，对比K8s和传统使用方式的差异：

| 对比 | ECS | K8s | 说明 |
| --- |  ---    |   ---   |  ---  |
| 申请ECS | 手动 | 自动 | 部署时，ECS需要手动申请，K8s自动申请 |
| 安装包 | 脚本 | 镜像 | Docker方式更优，版本管理，可Cache |
| 看门狗 | 手动 | 自动 | SRS异常退出由看门狗重新拉起，非K8s需要手动安装，<br/>K8s自动管理和拉起服务 |
| 更换ECS | 手动 | 自动 | ECS更换时，非K8s需要手动申请，修改SLB，安装服务，<br/>K8s自动迁移服务，更新SLB配置监听和保活等 |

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
        imagePullPolicy: IfNotPresent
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
        imagePullPolicy: IfNotPresent
        ports:
        - containerPort: 80
        volumeMounts:
        - name: cache-volume
          mountPath: /usr/share/nginx/html
          readOnly: true
      - name: srs-cp-files
        image: ossrs/srs:3
        imagePullPolicy: IfNotPresent
        volumeMounts:
        - name: cache-volume
          mountPath: /tmp/html
          readOnly: false
        command: ["/bin/sh"]
        args: ["-c", "cp -R ./objs/nginx/html/* /tmp/html/; sleep infinity"]
EOF
```

> Note: Nginx的默认目录是`/usr/share/nginx/html`，若不是请改成你自己的目录。

> Remark: 我们启动了一个`srs-cp-files`的container，拷贝SRS默认的文件，参考[#1603](https://github.com/ossrs/srs/issues/1603).

**Step 2:** 创建一个服务[k8s service](https://v1-14.docs.kubernetes.io/docs/concepts/services-networking/service)，使用SLB对外提供流媒体服务：

```bash
cat <<EOF | kubectl apply -f -
apiVersion: v1
kind: Service
metadata:
  name: srs-origin-service
spec:
  type: LoadBalancer
  selector:
    app: srs
  ports:
  - name: srs-origin-service-80-80
    port: 80
    protocol: TCP
    targetPort: 80
  - name: srs-origin-service-1935-1935
    port: 1935
    protocol: TCP
    targetPort: 1935
  - name: srs-origin-service-1985-1985
    port: 1985
    protocol: TCP
    targetPort: 1985
  - name: srs-origin-service-8080-8080
    port: 8080
    protocol: TCP
    targetPort: 8080
EOF
```

> Note: 这里我们选择ACK自动创建SLB和EIP，也可以手动指定SLB，参考[指定购买的SLB和EIP](v4_CN_K8s#ack-srs-buy-slb-eip)。

**Step 3:** 大功告成。你可以推拉流了，其中HLS流可以从SRS(8080)播放，也可以从Nginx(80)播放：

* Publish RTMP to `rtmp://28.170.32.118/live/livestream` or [to origin](v4_CN_K8s#ack-srs-publish-demo-stream-to-origin).
* Play RTMP from [rtmp://28.170.32.118/live/livestream](http://ossrs.net/players/srs_player.html?app=live&stream=livestream&server=28.170.32.118&port=1935&autostart=true&vhost=28.170.32.118)
* Play HTTP-FLV from [http://28.170.32.118:8080/live/livestream.flv](http://ossrs.net/players/srs_player.html?app=live&stream=livestream.flv&server=28.170.32.118&port=8080&autostart=true&vhost=28.170.32.118&schema=http)
* Play HLS from [http://28.170.32.118:8080/live/livestream.m3u8](http://ossrs.net/players/srs_player.html?app=live&stream=livestream.m3u8&server=28.170.32.118&port=8080&autostart=true&vhost=28.170.32.118&schema=http)
* Play HLS from [http://28.170.32.118/live/livestream.m3u8](http://ossrs.net/players/srs_player.html?app=live&stream=livestream.m3u8&server=28.170.32.118&port=80&autostart=true&vhost=28.170.32.118&schema=http)

> Note: 请将上面的EIP换成你自己的，可用命令`kubectl get svc/srs-origin-service`查看你的EIP。

## SRS Edge Cluster for High Concurrency Streaming

本章描述了基于K8s，如何构建Edge Cluster实现高并发流媒体播放。

Edge Cluster实现了合并回源，对于某一路流，不管有多少客户端播放，Edge Server都只会从Origin Server取一路流，这样可以通过扩展Edge Cluster来增加支持的播放能力，也就是CDN网络具备的重要能力：高并发。

> Note: Edge Cluster根据客户端播放的协议不同，可以分为[RTMP Edge Cluster](https://github.com/ossrs/srs/wiki/v3_CN_SampleRTMPCluster)或[HTTP-FLV Edge Cluster](https://github.com/ossrs/srs/wiki/v3_CN_SampleHttpFlvCluster)，详细请参考相关Wiki。

对于自建源站，没有那么多播放量，为何不建议使用[SRS单源站](v4_CN_K8s#quick-start)直接提供服务，而要用Edge Cluster呢？主要场景分析如下：

* 防止Origin过载，即使推流非常少而且播放的流也不多，比如自建源站后使用CDN回源，在多家CDN回源时，也可能一个CDN一条流会有多个回源连接。使用Edge能保护Origin不因为回源造成Origin问题，最多就是某些Edge被回源打挂。
* 可以使用多个Edge Cluster（只需要再加srs-edge-service就可以），对外用不同的SLB暴露，可以针对每个SLB限流，防止CDN之间互相干扰。这样能保证某些CDN是可用的，而不是Origin挂了后所有CDN都不可用。
* 分离Origin关键业务，将下行流媒体分发业务交给Edge Cluster，Origin可以做切片、DVR、鉴权等关键业务，避免业务之间互相干扰。

![ACK: SRS Edge Cluster for High Concurrency Streaming](./images/ack-srs-edge-cluster-for-high-concurrency-streaming.png)

在这个场景下，对比K8s和传统使用方式的差异：

| 对比 | ECS | K8s | 说明 |
| --- |  ---    |   ---   |  ---  |
| 申请ECS | 手动 | 自动 | 部署时，ECS需要手动申请，K8s自动申请 |
| 安装包 | 脚本 | 镜像 | Docker方式更优，版本管理，可Cache |
| 看门狗 | 手动 | 自动 | SRS异常退出由看门狗重新拉起，非K8s需要手动安装，<br/>K8s自动管理和拉起服务 |
| 更换ECS | 手动 | 自动 | ECS更换时，非K8s需要手动申请，修改SLB，安装服务，<br/>K8s自动迁移服务，更新SLB配置监听和保活等 |
| 配置 | 文件 | Volume | ECS需要手动管理配置；K8s配置在ConfigMap，<br/>通过Volume挂载为配置文件，扩容时不用变更 |
| 扩容 | 手动 | 自动 | 需要新开进程时，ECS需要申请部署和配置，<br/>K8s只需要修改Replicas数目即可(也可自动扩容) |
| 发现 | 手动 | 自动 | Origin变更IP时，ECS需要手动修改配置，<br/>K8s自动通知边缘和自动发现 |
| SLB | 手动 | 自动 | 新增Edge时，ECS需要手动更新SLB配置，<br/>K8s自动更新SLB配置 |

**Step 1:** 创建SRS和Nginx源站应用和服务。

* `srs-origin-deployment`: 创建一个无状态应用[k8s deployment](https://v1-14.docs.kubernetes.io/docs/concepts/workloads/controllers/deployment)，运行SRS Origin Server和Nginx，HLS写入共享[Volume](https://v1-14.docs.kubernetes.io/docs/concepts/storage/volumes/#emptydir)：
* `srs-origin-service`: 创建一个服务[k8s service](https://v1-14.docs.kubernetes.io/docs/concepts/services-networking/service)，基于ClusterIP提供Origin服务，供内部Edge Server调用。
* `srs-http-service`: 创建一个服务[k8s service](https://v1-14.docs.kubernetes.io/docs/concepts/services-networking/service)，基于SLB提供HTTP服务，Nginx对外提供HLS服务。

```bash
cat <<EOF | kubectl apply -f -
apiVersion: apps/v1
kind: Deployment
metadata:
  name: srs-origin-deployment
  labels:
    app: srs-origin
spec:
  replicas: 1
  selector:
    matchLabels:
      app: srs-origin
  template:
    metadata:
      labels:
        app: srs-origin
    spec:
      volumes:
      - name: cache-volume
        emptyDir: {}
      containers:
      - name: srs
        image: ossrs/srs:3
        imagePullPolicy: IfNotPresent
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
        imagePullPolicy: IfNotPresent
        ports:
        - containerPort: 80
        volumeMounts:
        - name: cache-volume
          mountPath: /usr/share/nginx/html
          readOnly: true
      - name: srs-cp-files
        image: ossrs/srs:3
        imagePullPolicy: IfNotPresent
        volumeMounts:
        - name: cache-volume
          mountPath: /tmp/html
          readOnly: false
        command: ["/bin/sh"]
        args: ["-c", "cp -R ./objs/nginx/html/* /tmp/html/; sleep infinity"]

---

apiVersion: v1
kind: Service
metadata:
  name: srs-origin-service
spec:
  type: ClusterIP
  selector:
    app: srs-origin
  ports:
  - name: srs-origin-service-1935-1935
    port: 1935
    protocol: TCP
    targetPort: 1935

---

apiVersion: v1
kind: Service
metadata:
  name: srs-http-service
spec:
  type: LoadBalancer
  selector:
    app: srs-origin
  ports:
  - name: srs-http-service-80-80
    port: 80
    protocol: TCP
    targetPort: 80
  - name: srs-http-service-1985-1985
    port: 1985
    protocol: TCP
    targetPort: 1985
EOF
```

> Remark: 我们启动了一个`srs-cp-files`的container，拷贝SRS默认的文件，参考[#1603](https://github.com/ossrs/srs/issues/1603).

> Note: Origin Server在集群内部提供流媒体源站服务，内部域名为`srs-origin-service`，Edge Server会通过该域名连接到Origin Server。

> Note: Nginx通过Shared Volume读取SRS Origin生成的切片，对外提供HLS服务。

> Note: 这里我们选择ACK自动创建SLB和EIP，也可以手动指定SLB，参考[指定购买的SLB和EIP](v4_CN_K8s#ack-srs-buy-slb-eip)。

<a name="ack-srs-config-map-mount-as-file"></a>

**Step 2:** 创建SRS边缘配置、应用和服务。

* `srs-edge-config`: 创建一个配置[k8s ConfigMap](https://v1-14.docs.kubernetes.io/docs/tasks/configure-pod-container/configure-pod-configmap/#understanding-configmaps-and-pods)，存储了SRS Edge Server使用的配置文件。
* `srs-edge-deployment`: 创建一个无状态应用[k8s deployment](https://v1-14.docs.kubernetes.io/docs/concepts/workloads/controllers/deployment)，运行多个SRS Edge Server。
* `srs-edge-service`: 创建一个服务[k8s service](https://v1-14.docs.kubernetes.io/docs/concepts/services-networking/service)基于SLB对外提供流媒体服务。

```bash
cat <<EOF | kubectl apply -f -
apiVersion: v1
kind: ConfigMap
metadata:
  name: srs-edge-config
data:
  srs.conf: |-
    listen              1935;
    max_connections     1000;
    daemon              off;
    http_api {
        enabled         on;
        listen          1985;
    }
    http_server {
        enabled         on;
        listen          8080;
    }
    vhost __defaultVhost__ {
        cluster {
            mode            remote;
            origin          srs-origin-service;
        }
        http_remux {
            enabled     on;
        }
    }

---

apiVersion: apps/v1
kind: Deployment
metadata:
  name: srs-edge-deployment
  labels:
    app: srs-edge
spec:
  replicas: 3
  selector:
    matchLabels:
      app: srs-edge
  template:
    metadata:
      labels:
        app: srs-edge
    spec:
      volumes:
      - name: config-volume
        configMap:
          name: srs-edge-config
      containers:
      - name: srs
        image: ossrs/srs:3
        imagePullPolicy: IfNotPresent
        ports:
        - containerPort: 1935
        - containerPort: 1985
        - containerPort: 8080
        volumeMounts:
        - name: config-volume
          mountPath: /usr/local/srs/conf

---

apiVersion: v1
kind: Service
metadata:
  name: srs-edge-service
spec:
  type: LoadBalancer
  selector:
    app: srs-edge
  ports:
  - name: srs-edge-service-1935-1935
    port: 1935
    protocol: TCP
    targetPort: 1935
  - name: srs-edge-service-8080-8080
    port: 8080
    protocol: TCP
    targetPort: 8080
EOF
```

> Note: Edge Server的配置中，通过Service注册的内部域名`srs-origin-service`，连接到Origin Server。

> Note: 这里我们选择ACK自动创建SLB和EIP，也可以手动指定SLB，参考[指定购买的SLB和EIP](v4_CN_K8s#ack-srs-buy-slb-eip)。

**Step 3:** 大功告成。你可以推拉流了，其中HLS流可以从Nginx(80)播放，RTMP和HTTP-FLV从SRS播放：

* Publish RTMP to `rtmp://28.170.32.118/live/livestream` or [to origin](v4_CN_K8s#ack-srs-publish-demo-stream-to-origin) or [to edge](v4_CN_K8s#ack-srs-publish-demo-stream).
* Play RTMP from [rtmp://28.170.32.118/live/livestream](http://ossrs.net/players/srs_player.html?app=live&stream=livestream&server=28.170.32.118&port=1935&autostart=true&vhost=28.170.32.118)
* Play HTTP-FLV from [http://28.170.32.118:8080/live/livestream.flv](http://ossrs.net/players/srs_player.html?app=live&stream=livestream.flv&server=28.170.32.118&port=8080&autostart=true&vhost=28.170.32.118&schema=http)
* Play HLS from [http://28.170.32.118/live/livestream.m3u8](http://ossrs.net/players/srs_player.html?app=live&stream=livestream.m3u8&server=28.170.32.118&port=80&autostart=true&vhost=28.170.32.118&schema=http)

> Note: 请将上面的EIP换成你自己的，可用命令`kubectl get svc/srs-http-service`或`kubectl get svc/srs-edge-service`查看你的EIP。

> Note: 如果是自动创建SLB和EIP，那么HLS和RTMP/HTTP-FLV的IP是不一样的，你可以选择手动指定SLB，这两个服务可以用同一个SLB，参考[指定购买的SLB和EIP](v4_CN_K8s#ack-srs-buy-slb-eip)。

<a name="ack-srs-publish-demo-stream-to-edge"></a>

集群中若已经有Edge(边缘)服务`srs-edge-service`，也可以创建无状态应用[k8s deployment](https://v1-14.docs.kubernetes.io/docs/concepts/workloads/controllers/deployment)，推流到SRS边缘：

```bash
cat <<EOF | kubectl apply -f -
apiVersion: apps/v1
kind: Deployment
metadata:
  name: srs-livestream-deployment
  labels:
    app: srs-livestream
spec:
  replicas: 1
  selector:
    matchLabels:
      app: srs-livestream
  template:
    metadata:
      labels:
        app: srs-livestream
    spec:
      containers:
      - name: encoder
        image: ossrs/srs:encoder
        imagePullPolicy: IfNotPresent
        command: ["/bin/sh"]
        args:
        - "-c"
        - >
          while true; do
            ffmpeg -re -i ./doc/source.200kbps.768x320.flv -c copy \
              -f flv rtmp://srs-edge-service/live/livestream && continue;
            sleep 3;
          done

---

apiVersion: apps/v1
kind: Deployment
metadata:
  name: srs-avatar-deployment
  labels:
    app: srs-avatar
spec:
  replicas: 1
  selector:
    matchLabels:
      app: srs-avatar
  template:
    metadata:
      labels:
        app: srs-avatar
    spec:
      containers:
      - name: encoder
        image: ossrs/srs:encoder
        imagePullPolicy: IfNotPresent
        command: ["/bin/sh"]
        args:
        - "-c"
        - >
          while true; do
            ffmpeg -re -i ./doc/source.200kbps.768x320.flv -c copy \
              -f flv rtmp://srs-edge-service/live/avatar && continue;
            sleep 3;
          done
EOF
```

> Note: 若存在源站服务，可以直接推源站，参考[to origin](v4_CN_K8s#ack-srs-publish-demo-stream-to-origin)。

Winlin 2020.02
