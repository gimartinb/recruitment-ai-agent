#!/bin/bash
rm -rf node_modules package-lock.json
npm cache clean --force
sleep 1
npm install
npm start     
