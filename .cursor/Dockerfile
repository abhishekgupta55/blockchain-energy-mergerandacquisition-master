# Base image for the Cloud Agent environment.
#
# This project is a 2018-era Create React App (react-scripts 1.1.4 / webpack 3,
# React 16.3, web3 1.0.0-beta.26, ipfs-api). That toolchain does not run on
# modern Node: webpack 3 breaks under Node 17+ (OpenSSL 3) and several pinned
# dependencies use Node APIs removed after Node 10. Node 10 is the last release
# the stack was built against, so we pin it here.
#
# node:10-buster is buildpack-deps based and already ships git and curl, which
# are required because the lockfile references a git-hosted dependency
# (frozeman/WebSocket-Node) that npm fetches over git during install.
FROM node:10-buster

# Fail fast if the expected toolchain is ever missing.
RUN node --version && npm --version && git --version && curl --version | head -n 1
