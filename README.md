# elixir-df-alpine ⚠️

Bölüm 4 — Dockerfile base / libc / port.

Alpine/musl: builder `hexpm/elixir:...-alpine` → runtime `alpine:3.21` (musl JRE/BEAM). EXPOSE 4000.
Beklenen ⚠️: musl → BEAM için glibc-tabanlı OTel/agent inject zaten yok/skip; buna rağmen uygulama
çalışır, pod sağlıklı kalmalı. libc=musl.

- Dil/Framework: Elixir 1.18 / Plug+Cowboy (mix release)
- Bağımlılık: plug_cowboy; apk libstdc++/ncurses-libs/openssl/libgcc
- Mimari: Monolit · Build: Kaniko + sağlanan Dockerfile · Port: 4000 (EXPOSE) · **libc: musl**
