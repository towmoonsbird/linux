FROM gcc:12-bookworm AS builder

RUN apt update && apt install -y wget ca-certificates && rm -rf /var/lib/apt/lists/*

# 根据目标架构选择包，或用 apt 安装 cmake
ARG CMAKE_VERSION=3.30.5
ARG TARGETARCH=amd64
RUN wget -q https://github.com/Kitware/CMake/releases/download/v${CMAKE_VERSION}/cmake-${CMAKE_VERSION}-linux-${TARGETARCH}.tar.gz \
    && tar -xf cmake-${CMAKE_VERSION}-linux-${TARGETARCH}.tar.gz \
    && mv cmake-${CMAKE_VERSION}-linux-${TARGETARCH} /opt/cmake \
    && ln -s /opt/cmake/bin/cmake /usr/local/bin/cmake \
    && rm -f cmake-*.tar.gz \
    && cmake --version

WORKDIR /src
COPY . .

RUN cmake -B build -S . \
      -DCMAKE_BUILD_TYPE=Release \
      -DCMAKE_INSTALL_PREFIX=/opt/install
RUN cmake --build build -j$(nproc)
RUN cmake --install build

FROM debian:bookworm-slim
# 若缺运行库，这里补装
# RUN apt update && apt install -y libssl3 && rm -rf /var/lib/apt/lists/*
COPY --from=builder /opt/install/ /
ENV LD_LIBRARY_PATH=/usr/local/lib:/usr/lib
CMD ["/usr/local/bin/Linux1"]