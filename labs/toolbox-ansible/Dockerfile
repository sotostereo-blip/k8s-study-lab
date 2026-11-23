# Control node for the Ansible (RHCE) labs: AlmaLinux 9 with ansible-core, the collections the
# exam uses (ansible.posix, community.general), RHEL system roles, git and a web terminal (ttyd).
# Built FROM the managed node image, so it also runs systemd.
FROM k8s-study-lab/ansible-node:1
ARG TARGETARCH
ARG TTYD_VERSION=1.7.7
RUN dnf -y install ansible-core rhel-system-roles git python3-jmespath python3-netaddr \
      bash-completion man-db jq nano \
 && dnf clean all \
 && m=$(case "$TARGETARCH" in arm64) echo aarch64;; *) echo x86_64;; esac) \
 && curl -fsSL -o /usr/local/bin/ttyd "https://github.com/tsl0922/ttyd/releases/download/${TTYD_VERSION}/ttyd.${m}" \
 && chmod +x /usr/local/bin/ttyd \
 && ansible-galaxy collection install -p /usr/share/ansible/collections 'ansible.posix:==1.6.2' 'community.general:==8.6.11' \
 && ansible --version
# Local content for the roles and collections tasks (like the content server of the real exam)
COPY content /opt/content-src
RUN cd /opt/content-src && mkdir -p /opt/content/roles /opt/content/collections \
 && tar -czf /opt/content/roles/timezone-1.0.0.tar.gz timezone \
 && ansible-galaxy collection build labco/utils --output-path /opt/content/collections \
 && rm -rf /opt/content-src
COPY ttyd.service /etc/systemd/system/ttyd.service
COPY lab-control.service /etc/systemd/system/lab-control.service
COPY lab-ready /usr/local/bin/lab-ready
COPY lab-node /usr/local/bin/lab-node
COPY lab-ansible-base /usr/local/bin/lab-ansible-base
COPY bashrc /root/.bashrc
RUN chmod +x /usr/local/bin/lab-ready /usr/local/bin/lab-node /usr/local/bin/lab-ansible-base \
 && systemctl enable ttyd.service lab-control.service \
 && systemctl disable lab-node-key.service \
 && printf 'Host node1 node2 node3\n    StrictHostKeyChecking accept-new\n    UserKnownHostsFile /root/.ssh/known_hosts\n' > /etc/ssh/ssh_config.d/50-lab.conf
WORKDIR /root
