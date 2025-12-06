FROM gradle:8.10.2-jdk17 AS build

WORKDIR /workspace
COPY . /workspace

# Pre-fetch dependencies for faster builds
RUN gradle dependencies --no-daemon || true

CMD ["gradle", "bootRun"]

