#!/bin/bash

# Clear the logs.txt file
echo "Clearing logs.txt..."
echo "" > ./logs.txt

# Start Flutter run and stream logs to logs.txt
echo "Starting Flutter run with logs streaming to logs.txt..."
flutter run 2>&1 | tee ./logs.txt