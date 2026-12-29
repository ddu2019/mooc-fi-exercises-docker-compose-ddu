set -eux

### VERSIONS ###

ISTIOCTL_V="1.24.2"
JQ_V="1.7.1"
K9S_V="0.32.7"
KUBESCORE_V="1.19.0"
KUBECONFORM_V="0.6.7"
KUBECTL_V="1.38.0"
KUBECTX_V="0.9.5"
KUBENS_V="0.9.5"
K8SSPLITYAML_V="0.4.0"
KUBEVAL_V="0.16.1"
SOPS_V="3.9.4"
STERN_V="1.31.0"
TERRAFORM_V="1.10.4"
YQ_V="4.45.1"

### COMMANDS ###

# Work from a temporary directory for safer operations
INIT_DIR=$(pwd)
WORK_DIR=$(mktemp -d)
cd $WORK_DIR

curl -fsSL https://github.com/istio/istio/releases/download/$ISTIOCTL_V/istioctl-$ISTIOCTL_V-linux-amd64.tar.gz | tar -xzvf -
curl -fsSL https://github.com/jqlang/jq/releases/download/jq-$JQ_V/jq-linux-amd64 -o jq && chmod +x jq
curl -fsSL https://github.com/derailed/k9s/releases/download/v$K9S_V/k9s_Linux_amd64.tar.gz | tar -xzvf - && rm LICENSE README.md
curl -fsSL https://github.com/zegl/kube-score/releases/download/v"$KUBESCORE_V"/kube-score_"$KUBESCORE_V"_linux_amd64 -o kube-score && chmod +x kube-score
curl -fsSL https://github.com/yannh/kubeconform/releases/download/v$KUBECONFORM_V/kubeconform-linux-amd64.tar.gz | tar -xzvf - && rm LICENSE
curl -fsSLO https://dl.k8s.io/release/v$KUBECTL_V/bin/linux/amd64/kubectl -o kubectl && chmod +x kubectl
curl -fsSL https://github.com/ahmetb/kubectx/releases/download/v$KUBECTX_V/kubectx_v"$KUBECTX_V"_linux_x86_64.tar.gz | tar -xzvf - && rm LICENSE
curl -fsSL https://github.com/ahmetb/kubectx/releases/download/v$KUBECTX_V/kubens_v"$KUBENS_V"_linux_x86_64.tar.gz | tar -xzvf - && rm LICENSE
curl -fsSL https://github.com/mogensen/kubernetes-split-yaml/releases/download/v$K8SSPLITYAML_V/kubernetes-split-yaml_"$K8SSPLITYAML_V"_linux_amd64.tar.gz | tar -xvzf -
curl -fsSL https://github.com/instrumenta/kubeval/releases/download/v$KUBEVAL_V/kubeval-linux-amd64.tar.gz | tar -xvzf - && rm LICENSE README.md
curl -fsSL https://github.com/getsops/sops/releases/download/v$SOPS_V/sops-v$SOPS_V.linux.amd64 -o sops && chmod +x sops
curl -fsSL https://github.com/stern/stern/releases/download/v$STERN_V/stern_"$STERN_V"_linux_amd64.tar.gz | tar -xvzf - && rm LICENSE
curl -fsSLO https://releases.hashicorp.com/terraform/$TERRAFORM_V/terraform_"$TERRAFORM_V"_linux_amd64.zip && unzip terraform_"$TERRAFORM_V"_linux_amd64.zip  && rm LICENSE.txt terraform_"$TERRAFORM_V"_linux_amd64.zip
curl -fsSL https://github.com/mikefarah/yq/releases/download/v$YQ_V/yq_linux_amd64.tar.gz | tar -xvzf - && rm yq.1 install-man-page.sh && mv yq_linux_amd64 yq

# Move all files from temporary directory to the initial one
mv * $INIT_DIR
cd $INIT_DIR
rm -rf $WORK_DIR

