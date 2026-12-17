# A Kubernetes 1.37 node for the CKNE network labs (the version of the exam environment).
# Base: the kind node image (systemd, containerd, kubeadm/kubelet/kubectl). Added: sshd, network tools
# (tcpdump, conntrack, dig, iptables), the standard CNI plugins, the Cilium and Hubble command line tools,
# and the images of the labs (imported at boot, so a lab starts without big downloads).
FROM alpine:3.22 AS files
ARG TARGETARCH
ARG CRANE_VERSION=v0.20.2
ARG CNI_PLUGINS_VERSION=v1.10.0
RUN apk add --no-cache curl tar \
 && CRANE_ARCH=$([ "$TARGETARCH" = arm64 ] && echo arm64 || echo x86_64) \
 && curl -fsSL "https://github.com/google/go-containerregistry/releases/download/${CRANE_VERSION}/go-containerregistry_Linux_${CRANE_ARCH}.tar.gz" | tar -xz -C /usr/local/bin crane \
 && mkdir -p /out/cni \
 && curl -fsSL "https://github.com/containernetworking/plugins/releases/download/${CNI_PLUGINS_VERSION}/cni-plugins-linux-${TARGETARCH}-${CNI_PLUGINS_VERSION}.tgz" | tar -xz -C /out/cni
COPY images.txt /images.txt
RUN crane pull --platform "linux/${TARGETARCH}" $(grep -v '^#' /images.txt) /out/images.tar

FROM kindest/node:v1.37.0
RUN apt-get update \
 && apt-get install -y --no-install-recommends openssh-server vim-tiny nano less jq curl tcpdump conntrack dnsutils iputils-ping wireguard-tools \
 && apt-get clean && rm -rf /var/lib/apt/lists/* \
 && mkdir -p /run/sshd /opt/lab \
 && printf 'PermitRootLogin prohibit-password\nPasswordAuthentication no\n' > /etc/ssh/sshd_config.d/lab.conf
COPY --from=files /out/cni/ /opt/cni/bin/
COPY --from=files /out/images.tar /opt/lab/images.tar
COPY kubeadm.yaml /opt/lab/kubeadm.yaml
COPY lab-node /usr/local/bin/lab-node
COPY lab-node.service /etc/systemd/system/lab-node.service
COPY bashrc /root/.bashrc
RUN chmod +x /usr/local/bin/lab-node \
 && ln -sf /etc/systemd/system/lab-node.service /etc/systemd/system/multi-user.target.wants/lab-node.service \
 && ln -sf /usr/lib/systemd/system/ssh.service /etc/systemd/system/multi-user.target.wants/ssh.service
