# Terminal for the CKNE labs: the Kubernetes toolbox + ssh to the nodes, the cilium and hubble command
# line tools, and the files used at lab start (Cilium and cert-manager charts, Gateway API CRDs).
FROM k8s-study-lab/toolbox-kubeadm:1
ARG TARGETARCH
ARG CILIUM_VERSION=1.20.5
ARG CILIUM_CLI_VERSION=v0.20.3
ARG HUBBLE_VERSION=v1.20.5
ARG GATEWAY_API_VERSION=v1.6.1
ARG CERT_MANAGER_VERSION=v1.21.3
RUN apk add --no-cache yq bind-tools iproute2 tcpdump \
 && curl -fsSL "https://github.com/cilium/cilium-cli/releases/download/${CILIUM_CLI_VERSION}/cilium-linux-${TARGETARCH}.tar.gz" | tar -xz -C /usr/local/bin cilium \
 && curl -fsSL "https://github.com/cilium/hubble/releases/download/${HUBBLE_VERSION}/hubble-linux-${TARGETARCH}.tar.gz" | tar -xz -C /usr/local/bin hubble \
 && mkdir -p /opt/charts \
 && curl -fsSL -o /opt/charts/cilium.tgz "https://helm.cilium.io/cilium-${CILIUM_VERSION}.tgz" \
 && curl -fsSL -o /opt/charts/cert-manager.tgz "https://charts.jetstack.io/charts/cert-manager-${CERT_MANAGER_VERSION}.tgz" \
 && curl -fsSL -o /opt/charts/gateway-api.yaml "https://github.com/kubernetes-sigs/gateway-api/releases/download/${GATEWAY_API_VERSION}/standard-install.yaml"
COPY values /opt/lab
COPY bashrc /root/.bashrc
COPY ssh_config /root/.ssh/config
COPY entrypoint.sh /entrypoint.sh
COPY lab-bootstrap lab-ready lab-net /usr/local/bin/
RUN chmod +x /entrypoint.sh /usr/local/bin/lab-*
