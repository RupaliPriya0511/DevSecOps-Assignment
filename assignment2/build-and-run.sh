#!/bin/bash

echo "Building multi-stage image..."
docker build -t assignment2-multi .

echo "Building single-stage image..."
docker build -f Dockerfile.single -t assignment2-single .

echo "Image size comparison:"
docker images | grep assignment2

echo "Running multi-stage container..."
docker run -d -p 3000:3000 --name assignment2-app assignment2-multi

echo "Testing application..."
sleep 3
curl http://localhost:3000
curl http://localhost:3000/health

echo "Container is running on http://localhost:3000"