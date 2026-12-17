#!/bin/bash
# New SSH key for every lab, wait for the kubeconfig of each control plane (LAB_CLUSTERS), prepare the
# cluster in the background (lab-bootstrap), start the web terminal.
mkdir -p /lab/ssh /root/.kube
[ -s /lab/ssh/id_ed25519 ] || ssh-keygen -q -t ed25519 -N '' -C lab -f /lab/ssh/id_ed25519
files=
for c in ${LAB_CLUSTERS:-controlplane}; do
  until [ -s "/lab/kube/$c" ]; do sleep 1; done
  # unique user name, short context name (= the cluster name)
  sed -e "s/kubernetes-admin@$c/$c/g" -e "s/kubernetes-admin/admin-$c/g" "/lab/kube/$c" > "/root/.kube/$c"
  files="$files:/root/.kube/$c"
done
KUBECONFIG="${files#:}" kubectl config view --flatten > /root/.kube/config && chmod 600 /root/.kube/config
lab-bootstrap &
exec ttyd -W -p 7681 -t fontSize=14 -t titleFixed="ckne lab" bash
