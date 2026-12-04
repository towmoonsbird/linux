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
# 最终输出的镜像，只包含最后一条 FROM 及其之后的层，最后一个from之前的layer不管了，需要保留的文件要再次copy。
FROM debian:bookworm-slim
WORKDIR /opt/install/bin
COPY --from=builder /opt/install /opt/install
COPY --from=builder /src/aaa.txt /opt/install/bin
COPY --from=builder /src/bbb /opt/install/bin

# 把程序放到 PATH，或者直接指定完整路径启动
ENV PATH="/opt/install/bin:${PATH}"

# 关键：指定前台常驻程序
CMD ["/opt/install/bin/Linux1"]