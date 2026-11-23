# Managed node for the Ansible (RHCE) labs: AlmaLinux 9 (a RHEL 9 rebuild) with systemd as PID 1,
# sshd, python3 and sudo. The user `ansible` logs in with the lab SSH key from the control node
# (shared through the /lab volume) and may use sudo without a password (privilege escalation).
FROM almalinux/9-init:9.8-20261027
RUN dnf -y install openssh-server openssh-clients sudo python3 procps-ng iproute hostname \
      firewalld cronie tar gzip which less vim-minimal \
 && dnf clean all \
 && useradd -m ansible \
 && echo 'ansible ALL=(ALL) NOPASSWD: ALL' > /etc/sudoers.d/ansible && chmod 440 /etc/sudoers.d/ansible \
 && systemctl enable sshd \
 && systemctl mask systemd-logind.service getty@tty1.service console-getty.service \
 && rm -f /etc/machine-id && : > /etc/machine-id
COPY lab-node-key.service /etc/systemd/system/lab-node-key.service
RUN systemctl enable lab-node-key.service
STOPSIGNAL SIGRTMIN+3
CMD ["/sbin/init"]
