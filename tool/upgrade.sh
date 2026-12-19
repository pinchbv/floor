#!/bin/bash

# Make foreach_module script executable, in case it isn't yet
chmod u+x foreach_module.sh

# Run flutter pub upgrade on every module
./foreach_module.sh 'flutter pub upgrade'
