#!/bin/bash

docker run -it --rm --name bloodhound-bin-docker-tmp \
  -v "$(pwd)":/bloodhound \
  kalilinux/kali-rolling /bin/bash -c "chmod +x /bloodhound/docker-script.sh && /bloodhound/docker-script.sh"
