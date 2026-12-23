# syntax=docker/dockerfile:1
# Multi-arch static build for mcqueens-tea-cup (McQueen's Tea Cup Discord bot).
#
# PREREQUISITE — NOT buildable while go.mod keeps its LOCAL-DEV replace:
#   replace github.com/Duke40199/sega-idac-client => ../sega-idac-client
# That sibling path is outside the Docker build context, so the module can't
# resolve here. Do the go-live steps go.mod documents first: publish/tag
# sega-idac-client, drop the replace, then
#   go get github.com/Duke40199/sega-idac-client@vX.Y.Z
# If that repo is private, also let `go mod download` authenticate (uncomment
# GOPRIVATE below and pass a GitHub token via a --secret git-credential mount);
# if it's public, nothing extra is needed.
#
# Base is golang:1.26 because sega-idac-client's go.mod requires Go 1.26.
FROM --platform=$BUILDPLATFORM golang:1.26 AS build
ARG TARGETOS TARGETARCH
# ENV GOPRIVATE=github.com/Duke40199/*   # uncomment if sega-idac-client is private
WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY . .
# -tags timetzdata embeds the IANA tz database into the binary: the bot calls
# time.LoadLocation for the OB downtime windows, and distroless/static ships no
# /usr/share/zoneinfo — without this, those lookups fail at runtime.
RUN CGO_ENABLED=0 GOOS=${TARGETOS} GOARCH=${TARGETARCH} \
    go build -trimpath -tags timetzdata -ldflags="-s -w" -o /out/mckween ./cmd/mckween

# Distroless runtime: no shell, nonroot. Ships CA certs (needed for Supabase TLS and
# Discord HTTPS). Config comes from env (ConfigMap + Secret); no .env is baked in.
FROM gcr.io/distroless/static-debian12:nonroot
COPY --from=build /out/mckween /mckween
EXPOSE 10000
USER nonroot:nonroot
ENTRYPOINT ["/mckween"]
