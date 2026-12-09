# Build-only image: compiles the Linux release binary, nothing else.
FROM rust:1-bookworm AS build
ARG OXIDEVAULT_REPO=https://github.com/rixrix/oxidevault.git
ARG OXIDEVAULT_REF=v0.2.0
RUN apt-get update && apt-get install -y --no-install-recommends \
    git pkg-config cmake clang libssl-dev libfontconfig1-dev libfreetype6-dev \
    libxkbcommon-dev libxkbcommon-x11-dev libwayland-dev libx11-dev \
    libxcb1-dev libxcb-xkb-dev libx11-xcb-dev libasound2-dev \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /src
RUN git clone "$OXIDEVAULT_REPO" . && git checkout "$OXIDEVAULT_REF"
RUN cargo build --release --locked -p oxidevault-app

FROM scratch AS artifact
COPY --from=build /src/target/release/oxidevault* /
