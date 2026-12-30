# Prepare the build environment.
FROM docker.io/golang:1.26-alpine3.22 AS build-env

RUN apk upgrade -U --force-refresh --no-cache && apk add --no-cache --purge --clean-protected -l -u make git

# Copy the Ergo source code.
WORKDIR /go/src/github.com/ergochat/ergo
ADD https://github.com/ergochat/ergo.git#v2.19.3 .

# Compile.
RUN make install

# Prepare the destination container.
FROM docker.io/alpine:3.22

# Metadata.
LABEL upstream="Daniel Oaks <daniel@danieloaks.net>,Daniel Thamdrup <dallemon@protonmail.com>" \
      fork="alice boars <contact@ffi.lol>" \
      description="Ergo is a modern, experimental IRC server written in Go"

# Copy binaries and defaults/examples.
COPY --from=build-env /go/bin/ergo /usr/bin/ergo
COPY --from=build-env /go/src/github.com/ergochat/ergo/languages \
                      /usr/share/ergo/languages
COPY --from=build-env /go/src/github.com/ergochat/ergo/default.yaml \
                      /go/src/github.com/ergochat/ergo/ergo.motd \
                      /usr/share/ergo/
