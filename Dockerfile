# --- build: mix release (alpine/musl builder) ---
FROM hexpm/elixir:1.18.4-erlang-27.3.4-alpine-3.21.3 AS build
ENV MIX_ENV=prod
WORKDIR /app
RUN mix local.hex --force && mix local.rebar --force
COPY mix.exs mix.lock ./
RUN mix deps.get --only prod
RUN mix deps.compile
COPY lib lib
RUN mix release

# --- runtime: alpine (musl, NON-glibc) ---
FROM alpine:3.21
RUN apk add --no-cache libstdc++ ncurses-libs openssl libgcc
WORKDIR /app
ENV MIX_ENV=prod PORT=4000
COPY --from=build /app/_build/prod/rel/app ./
EXPOSE 4000
CMD ["bin/app", "start"]
