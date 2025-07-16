#!/bin/bash

echo "Waiting for the producer to be ready"

until curl -u user1:pass1 -s http://rabbitmq1:15672/api/healthchecks/node | grep '"status":"ok"'; do sleep 2; done

echo "rabbitmq1 is ready. Starting rabbitmq2..."

exec rabbitmq-server
