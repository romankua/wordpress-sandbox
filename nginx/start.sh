#!/bin/bash

echo 'Nginx is starting under: http://${SERVER_NAME} or https://${SERVER_NAME}"

nginx -g 'daemon off;'
