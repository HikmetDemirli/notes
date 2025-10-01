#!/usr/bin/bash

echo "pipenv environment activated"

pipenv shell

if [ $? -ne 0 ]; then
echo "Error activating pipenv environment"
exit 1
fi

echo "Pipenv environment activated"