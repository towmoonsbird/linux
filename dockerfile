# 使用 Fedora 作为构建阶段基础镜像
FROM fedora:latest AS builder

# 安装构建工具和 CMake
RUN dnf install -y cmake gcc gcc-c++ make \
    && dnf clean all

WORKDIR /src

# 复制源码
COPY . .

# 配置、构建、安装
RUN cmake -B build -S . \
      -DCMAKE_BUILD_TYPE=Release \
      -DCMAKE_INSTALL_PREFIX=/opt/install
RUN cmake --build build -j$(nproc)
RUN cmake --install build

# 运行阶段（示例，可按需保留你原来的 debian:bookworm-slim）
FROM debian:bookworm-slim
COPY --from=builder /opt/install /opt/install