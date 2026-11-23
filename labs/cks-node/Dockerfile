# A kubeadm control-plane node for CKS tasks that need a real node: kube-bench (CIS benchmark),
# API server / kubelet / etcd flags in static Pod manifests, and Falco running on the node.
# Base: the kubeadm lab node (kind node image, systemd, containerd, kubeadm 1.36, sshd).
FROM k8s-study-lab/kubeadm-node:1
ARG TARGETARCH
ARG KUBE_BENCH_VERSION=0.16.0
ARG FALCO_VERSION=0.45.2
RUN curl -fsSL -o /tmp/kube-bench.deb \
      "https://github.com/aquasecurity/kube-bench/releases/download/v${KUBE_BENCH_VERSION}/kube-bench_${KUBE_BENCH_VERSION}_linux_${TARGETARCH}.deb" \
 && dpkg -i /tmp/kube-bench.deb && rm /tmp/kube-bench.deb \
 && m=$(case "$TARGETARCH" in arm64) echo aarch64;; *) echo x86_64;; esac) \
 && curl -fsSL "https://download.falco.org/packages/bin/${m}/falco-${FALCO_VERSION}-${m}.tar.gz" \
    | tar -xz -C / --strip-components=1 \
 && falco --version
COPY falco.service /etc/systemd/system/falco.service
COPY lab-cks /usr/local/bin/lab-cks
RUN chmod +x /usr/local/bin/lab-cks
