#!/bin/bash

SERVICE_NAME="writefreely_writefreely"
CURRENT_REPLICAS=$(docker service ls --filter name=$SERVICE_NAME --format "{{.Replicas}}" | cut -d "/" -f 1)

echo "Current replicas: $CURRENT_REPLICAS"

if [ "$CURRENT_REPLICAS" -lt 2 ]; then
  echo "Scaling service to 2 replicas..."
  docker service scale $SERVICE_NAME=2
else
  echo "Scaling service back to 1 replica..."
  docker service scale $SERVICE_NAME=1
fi

docker service ls