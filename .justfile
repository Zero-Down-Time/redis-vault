set dotenv-load

# Rust owns the root namespace
import '.ci/rust.just'

# container image tasks
mod container '.ci/container.just'

default: build

# grype scan of the debug musl binary: built in the builder, scanned on the host
scan:
    just use-builder build
    grype file:target/x86_64-alpine-linux-musl/debug/redis-vault
