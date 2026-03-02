clear
sudo apt update
sudo swapoff -a
sudo sed -i '/ swap / s/^\(.*\)$/#\1/g' /etc/fstab
sudo tee /etc/modules-load.d/containerd.conf <<EOF
overlay
br_netfilter
EOF

sudo modprobe overlay
sudo modprobe br_netfilter
sudo tee /etc/sysctl.d/kubernetes.conf <<EOF
net.bridge.bridge-nf-call-ip6tables = 1
net.bridge.bridge-nf-call-iptables = 1
net.ipv4.ip_forward = 1
EOF

sudo sysctl --system
sudo apt install -y ca-certificates curl gnupg lsb-release
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt update
sudo apt install -y containerd.io
containerd config default | sudo tee /etc/containerd/config.toml >/dev/null 2>&1
sudo sed -i 's/SystemdCgroup = false/SystemdCgroup = true/g' /etc/containerd/config.toml
sudo systemctl restart containerd
sudo systemctl enable containerd
sudo systemctl status containerd
clear
sudo systemctl status containerd
sudo apt-get update
sudo apt-get install -y apt-transport-https ca-certificates curl gpg

clear
sudo apt-get update
sudo apt-get install -y apt-transport-https ca-certificates curl gpg
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://pkgs.k8s.io/core:/stable:/v1.33/deb/Release.key | sudo gpg --dearmor -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg
echo 'deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.33/deb/ /' | sudo tee /etc/apt/sources.list.d/kubernetes.list
sudo apt-get update
sudo apt-get install -y kubelet=1.33.0-1.1 kubeadm=1.33.0-1.1 kubectl=1.33.0-1.1
sudo apt-mark hold kubelet kubeadm kubectl
sudo systemctl enable --now kubelet
vi kubeadm-config.yaml
sudo kubeadm init --config kubeadm-config.yaml
mkdir -p $HOME/.kube
sudo cp -i /etc/kubernetes/admin.conf $HOME/.kube/config
sudo chown $(id -u):$(id -g) $HOME/.kube/config
export KUBECONFIG=/etc/kubernetes/admin.conf
kubectl apply -f https://raw.githubusercontent.com/projectcalico/calico/v3.28.0/manifests/calico.yaml
ps aux | grep kubelet
clear
kubectl get nodes -o wide
kubectl get pods -n kube-system
ps aux | grep kubelet
kubectl -n kube-system logs -l component=kube-controller-manager --tail=200 | grep cloud
kubectl cluster-info
kubectl get pods -n kube-system | grep calico
kubectl get --raw='/healthz'
sudo kubeadm certs check-expiration
kubectl get nodes -o json | jq '.items[].spec.taints'
kubectl get po -A
kubeadm token create --print-join-command
kubectl get nodes -o wide
kubectl taint nodes ip-172-31-15-223 node.cloudprovider.kubernetes.io/uninitialized-
sudo cat /etc/kubernetes/admin.conf
clear
kubectl get nodes -o wide
kubectl taint nodes ip-172-31-27-82 node.cloudprovider.kubernetes.io/uninitialized-
kubectl taint nodes ip-172-31-15-223 node.cloudprovider.kubernetes.io/uninitialized-
clear
kubectl taint nodes ip-172-31-15-223 node.cloudprovider.kubernetes.io/uninitialized-
clear
kubectl get nodes -o wide
clear
kubectl get pods
kubectl get pods -A
vi tomcat-app.yaml
kubectl apply -f tomcat-app.yaml 
kubectl get pods
vi tomcat-lb.yaml
kubectl apply -f tomcat-lb.yaml 
kubectl get svc
kubectl get nodes -o wide
kubectl get svc
vi tomcat-lb.yaml
kubectl get svc
kubectl -n kube-system get pods | grep cloud
helm repo add aws-cloud-controller-manager https://kubernetes.github.io/cloud-provider-aws
helm repo update
snap install helm
snap install helm --classic
curl https://raw.githubusercontent.com/helm/helm/master/scripts/get-helm-3 | bash
helm version
helm repo add aws-cloud-controller-manager https://kubernetes.github.io/cloud-provider-aws
helm repo update
vi aws-ccm-values.yaml
helm install aws-cloud-controller-manager   aws-cloud-controller-manager/aws-cloud-controller-manager   -n kube-system   --values aws-ccm-values.yaml
kubectl -n kube-system get pods | grep cloud
kubectl -n kube-system get pods
kubectl get svc
kubectl describe service tomcat-web-app
kubectl get nodes-owide
kubectl get pods -owide
curl 10.244.226.138:8080
curl 10.105.143.19:8080
vi tomcat-lb.yaml
curl 10.105.143.19:8080
vi tomcat-lb.yaml
kubectl apply -f tomcat-lb.yaml
curl 10.105.143.19:8080

kubectl get pods -owide
kubectl get nodes-owide
kubectl get nodes -owide
kubectl get svc
clear
ls
vi external-name.yaml
kubectl apply -f external-name.yaml
kubectl get svc
curl ggogle.com
curl google.com
get pods
kubctl get pods
clear
kubectl get pods
kubectl exec -it tomcat -c tomcat -- /bin/bash
ls
clear
kubectl get pods
vi replica-set.yaml
kubectl apply -f replica-set.yaml
kubectl get pods
kubectl get replicaset
vi replica-set.yaml
kubectl get pods
kubectl delete pods --all
kubectl get pods
kubectl apply -f replica-set.yaml
kubectl get pods
kubectl get replicaset
kubectl get pods --show-label
kubectl get pods --show-labels
kubectl delete pod jenkins-replica-set-jn85d
get pods
kubectl get pods
clear
ls
kubectl get pods
kubectl scale rs jenkins-replica-set --replicaset=3
kubectl scale rs jenkins-replica-set --replicas=3
kubectl get pods
ls
kubectl apply -f tomcat-lb.yaml
kubectl apply -f tomcat-app.yaml
vi tomcat-app.yaml
vi tomcat-lb.yaml
clear
kubectl get pods
kubectl get pods -owide
kubectl delete pod jenkins-replica-set-jn85d
kubectl get pods -owide
# See which ReplicaSets exist
kubectl get rs
# Either scale it down to 0 (preferred while debugging)
kubectl scale rs jenkins-replica-set --replicas=0
# Or delete the RS entirely
kubectl delete rs jenkins-replica-set
kubectl get nodes
kubectl describe node ip-172-31-15-223 | egrep -A3 "Conditions|Pressure|Allocatable|Capacity"
kubectl describe node ip-172-31-15-223 | grep -i -A5 "Events"
sudo crictl images
sudo crictl rmi --prune
sudo du -sh /var/lib/containerd/*
sudo rm -rf /var/lib/containerd/io.containerd.snapshotter.v1.overlayfs/snapshots/*
sudo journalctl --vacuum-size=100M
sudo rm -rf /var/log/*.gz
sudo rm -rf /var/log/*-[0-9]*.log
sudo systemctl start kubelet
kubectl describe node ip-172-31-15-223 | grep -i diskpressure
df -h
df -i
sudo du -sh /var/lib/containerd/*
sudo du -sh /var/log/*
sudo systemctl stop kubelet
sudo rm -rf /var/lib/kubelet/pods/*
sudo systemctl start kubelet
sudo umount -l /var/lib/kubelet/pods/*/volumes/*/* 2>/dev/null
sudo umount -l /run/containerd/io.containerd.grpc.v1.cri/sandboxes/*/shm 2>/dev/null
sudo umount -l /run/containerd/io.containerd.runtime.v2.task/k8s.io/*/rootfs 2>/dev/null
sudo rm -rf /var/lib/kubelet/pods/*
sudo rm -rf /var/lib/containerd/io.containerd.snapshotter.v1.overlayfs/snapshots/*
sudo systemctl daemon-reload
sudo systemctl start containerd
sudo systemctl start kubelet
kubectl describe node ip-172-31-15-223 | grep -i diskpressure
clear
ls
kubectl exec -it tomcat -- bash
cd /usr/local/tomcat/webapps
# remove any old ROOT folder (may not exist)
rm -rf ROOT
# turn the sample app into the ROOT app
mv sample.war ROOT.war
kubectl exec -it tomcat -- bash
``
wget https://tomcat.apache.org/tomcat-11.0-doc/appdev/sample/sample.war -O sample.war
kubectl cp sample.war tomcat:/usr/local/tomcat/webapps/ROOT.war -c tomcat
kubectl exec -it tomcat -c tomcat -- ls /usr/local/tomcat/webapps
clear
kubectl get nodes
ls
# See what kubectl is trying to talk to
kubectl config view --minify
kubectl config current-context
kubectl cluster-info
export KUBECONFIG=/etc/kubernetes/admin.conf
kubectl cluster-info
systemctl status kubelet --no-pager
journalctl -u kubelet -n 200 --no-pager
kubectl get nodes
ls -l /var/lib/containerd/io.containerd.snapshotter.v1.overlayfs/snapshots/35/
``
systemctl stop kubelet
systemctl stop containerd
rm -rf /var/lib/containerd/io.containerd.snapshotter.v1.overlayfs/snapshots/*
rm -rf /var/lib/containerd/io.containerd.snapshotter.v1.overlayfs/metadata.db
systemctl start containerd
systemctl start kubelet
kubectl get nodes
systemctl stop kubelet
systemctl stop containerd
rm -rf /var/lib/containerd/*
systemctl start containerd
systemctl start kubelet
kubectl get nodes
clear
kubectl get nodes
ls
kubectl get pods
ss -lntp | grep 6443
crictl ps -a | egrep 'etcd|apiserver|scheduler|controller' || docker ps -a | egrep 'etcd|apiserver|scheduler|controller'
kubectl get nodes -o wide
kubectl get pod tomcat -o wide
kubectl delete pod tomcat
kubectl apply -f tomcat-app.yaml
``
kubectl get pods -o wide
kubectl get pods
clear
kubectl get nodes
kubectl get pods
helm ls
kubectl create namespace vinay-ns
kubectl get namespace
ls
vi pod-new.yaml
ls
kubectl apply -f pod-new.yaml
kubectl get pods
ls
vi nginx-deployment.yaml
kubectl apply -f  nginx-deployment.yaml
kubectl apply -f  nginx-deployment.yaml vinay-ns
kubectl apply -f  nginx-deployment.yaml -n vinay-ns
kubectl get pods -n vinay-ns 
kubectl get pods
kubectl delete rs -all
kubectl delete rs --all
kubectl delete deployment --all
kubectl delete pods --all
kubectl delete deployment --all -n vinay-ns
clear
kubectl get pods
ls
vi replica-set.yaml 
kubectl apply -f  replica-set.yaml
kubectl get pods
vi replica-set.yaml 
kubectl apply -f  replica-set.yaml
kubectl get pods
kubectl describe replicaset
kubectl describe pods
vi nginx-deployment.yaml
kubectl delete replicaset --all
kubectl apply -f nginx-deployment.yaml
kubectl get pods
kubectl get replicaset
kubectl get deployment
vi nginx-deployment.yaml
kubectl apply -f nginx-deployment.yaml
kubectl get pods
kubectl get replicaset
vi nginx-deployment.yaml
kubectl apply -f nginx-deployment.yaml
vi daemon-set.yaml
kubectl apply -f daemon-set.yaml
kubectl get daemonset
kubectl get nodes
kubect describe nodes ip-172-31-26-65
kubectl describe nodes ip-172-31-26-65
clear
kubctl get pods
clear
kubectl get pods
kubectl get pods -w
kubectl get nodes
clear
kubectl get nodes
kubectl describe node ip-172-31-15-223
kubectl taint node ip-172-31-15-223 colour=blue:NoSchedule 
kubectl describe node ip-172-31-15-223
kubectl get pods -owide
kubectl delete pods --all
kubectl get pods
kubectl get pods -owide
ls
vi daemon-set.yaml 
kubectl apply -f daemon-set.yaml
kubectl get pods
kubectl get pods -owide
kubectl describe node ip-172-31-15-223
kubectl get pods -owide
kubectl label node ip-172-31-15-223 
kubectl label node ip-172-31-15-223 size=big
kubectl get nodes --show-labels
kubectl taint node ip-172-31-15-223 colour=blue:NoSchedule-
kubectl get pods
kubectl delete daemonset nginx-daemonset-6lk9x
kubectl delete daemonset nginx-daemonset
ls
vi nginx-deployment.yaml 
kubectl apply -f nginx-deployment.yaml 
kubectl apply -f nginx-deployment.yaml
vi nginx-deployment.yaml
