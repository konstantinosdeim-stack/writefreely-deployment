#!/bin/bash

URL="http://localhost:8080"
REQUESTS=500
CONCURRENCY=20

echo "Starting stress test for $URL"
echo "Requests: $REQUESTS"
echo "Concurrency: $CONCURRENCY"

docker run --rm --network host jordi/ab -n $REQUESTS -c $CONCURRENCY $URL/