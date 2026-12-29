# Goal

Create an image containing tools useful for Kubernetes.

Create a docker compose file that uses this image and connects to a locally installed minikube.

# Pre-requisites

Install minikube

Copy the `~/.kube/config` content relevant to minikube to the local `.kube` folder.

Copy the `~/.minikube/ca.crt`, `~/.minikube/profiles/minikube/client.crt`, `~/.minikube/profiles/minikube/client.key` files to the local `.minikube` folder.

Make sure that the ownership of the folder and files is set to `1001:1001` to match the default USER of the container image.

Make sure that the minikube network is visible in `docker network ls` and is called `minikube`

# Usage

`docker compose up -d`

`docker exec -it devops /bin/bash`

# Test

Once connected to the container run `kubectl get -A pods` and confirm that you can see the minikube Pods.
