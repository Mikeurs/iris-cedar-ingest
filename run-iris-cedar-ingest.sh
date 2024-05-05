#!/bin/bash
# This script pulls down and runs the latest container image
# from the Gitlab image repository. Call this in a cronjob.
# Prerequisites:
# 1) An authfile with permission to pull the image must 
#    exist at ~/authfiles/iris-cedar-ingest-auth.json 
# 2) The fernet key file must exist at ~/.fernet_key.

case $HOSTNAME in
    uw2c-dataexe-d)
        ENVIRONMENT="dev"
        ;;
    uw2c-dataexe-t)
        ENVIRONMENT="test"
        ;;
    uw2c-dataexe-p)
        ENVIRONMENT="prod"
        ;;
    *)
        echo "Unknown hostname: $HOSTNAME"
        exit 1
        ;;
esac

podman run --pull=always \
--rm \
--authfile ~/authfiles/iris-cedar-ingest-auth.json \
--name iris-cedar-ingest \
--network host \
--mount type=bind,source=/home/svc.rsvc@beigenecorp.net/.fernet_key,target=/.fernet_key  \
-v /mnt/usrfiles:/mnt/usrfiles:rw \
--userns=keep-id \
--group-add keep-groups \
gitlab-ea.beigenecorp.net:5050/dsoe_si/iris-cedar-ingestion:latest --log=INFO $ENVIRONMENT
