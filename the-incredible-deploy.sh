#!/bin/bash

# quitte le script s'il a une erreur, donc si ça se rend à terminé, tout est bon
set -e

echo "Deploiement: The Incredible..."

# URL raw du fichier yaml sur mon github public
YAML_URL="https://raw.githubusercontent.com/Raph0x/deploiement_the_incredible/refs/heads/main/the-incredible.yaml"

# deploiement du gateway et des workers
kubectl apply -f "$YAML_URL"

# Si sa ne fonctionne pas, télécharger le .yaml:
# chemin relatif: kubectl apply -f ./the-incredible.yaml
# chemin absolu: kubectl apply -f /home/USER/the-incredible.yaml

# verification
echo "Etat du deploiement :"
kubectl get deployments the-incredible-gateway the-incredible-worker

echo "Etat des pods :"
kubectl get pods -l 'app in (the-incredible-gateway,the-incredible-worker)'

echo "Etat des services :"
kubectl get services the-incredible-gateway the-incredible-worker

echo "Deploiement terminer: The Incredible"