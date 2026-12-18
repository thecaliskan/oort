# OORT

## Lightweight Docker Base Image for PHP Applications

This repository provides a lightweight and optimized Docker base image for running Laravel Octane, Laravel Horizon, Laravel Reverb, Laravel Pulse, Laravel Scheduler, and Symfony Runner, Symfony Messenger, and Symfony Scheduler applications.

[![Docker Image CI](https://img.shields.io/github/actions/workflow/status/thecaliskan/oort/build.yml?branch=master)](https://github.com/thecaliskan/oort/actions)
[![Docker Image Size](https://img.shields.io/docker/image-size/thecaliskan/oort/latest)](https://hub.docker.com/r/thecaliskan/oort)
[![Docker Pulls](https://img.shields.io/docker/pulls/thecaliskan/oort)](https://hub.docker.com/r/thecaliskan/oort)
[![Docker Stars](https://img.shields.io/docker/stars/thecaliskan/oort)](https://hub.docker.com/r/thecaliskan/oort)
[![Docker Version](https://img.shields.io/docker/v/thecaliskan/oort/latest)](https://hub.docker.com/r/thecaliskan/oort)
[![License](https://img.shields.io/github/license/thecaliskan/oort)](https://github.com/thecaliskan/oort/blob/master/LICENSE)
[![Platforms](https://img.shields.io/badge/platforms-linux%2Famd64%20%7C%20linux%2Farm64%20%7C%20linux%2Fppc64le%20%7C%20linux%2Fs390x%20%7C%20linux%2Friscv64%20%7C%20macos%2Famd64%20%7C%20macos%2Farm64-blue)](https://hub.docker.com/r/thecaliskan/oort)

### Features

- Minimal and optimized image for performance
- Supports Laravel Octane, Laravel Horizon, and Laravel Scheduler 
- Supports Symfony Runner, Symfony Messenger, and Symfony Scheduler
- Pre-installed dependencies for a smooth setup 
- Secure and production-ready
- Multi-architecture support: linux/amd64, linux/arm64, linux/ppc64le, linux/s390x, linux/riscv64
- Daily updates with the latest PHP minor versions (e.g., PHP 8.5.2 → 8.5.3)
- Continuously updated system libraries to ensure security patches and new features are quickly integrated
- Ultra-lightweight with a total image size of just <img src="https://img.shields.io/docker/image-size/thecaliskan/oort/latest?label=" height="16" alt="Image Size"> carefully optimized by removing all unnecessary files, making it a market leader in efficiency
- Non-daemon based execution, ensuring the container only runs the specified command, minimizing resource consumption
- Supports all PHP versions that receive security updates (8.2, 8.3, 8.4 and 8.5), not just actively developed versions

## Documentation

[OORT Documentation](https://oort.thecaliskan.com) - Official documentation

## License

This project is open-source and available under the [MIT license](https://github.com/thecaliskan/oort/blob/master/LICENSE).
