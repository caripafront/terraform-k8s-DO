```zsh
terraform init 

terraform validate


terraform plan -out=plan.tfplan  -var "do_token=${DO_PAT}"

# para checkear las versiones de kubernetes en digital ocean
curl -X GET -H "Authorization: Bearer $DO_PAT" "https://api.digitalocean.com/v2/kubernetes/options" | jq

terraform destroy -auto-approve

#para probar kubernetes 
kubectl apply -f kube/test/hello-world.yaml
kubectl get pods -w 
kubectl get services -w 

kubectl delete -f hello-world.yaml

kubectl kustomize base/

kubectl apply -k base/

kubectl get all -n hello-world

kubectl port-forward -n hello-world service/hello-world-service 8080:80
```
