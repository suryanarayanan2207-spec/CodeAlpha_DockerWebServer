# CodeAlpha DevOps Internship - Task 4: Web Server using Docker

## Overview
This project packages a custom Nginx web server inside a lightweight Alpine Linux Docker container with automated health monitoring.

## Project Structure
- `Dockerfile`: Builds the Nginx image, copies the static site, and configures a 30-second health check.
- `index.html`: Custom HTML page served by Nginx.

## How to Run
1. **Build the Docker image:**
   ```bash
   docker build -t codealpha-webserver:v1 .
