#!/bin/sh
# ponytail: fixture-only stand-in for the real `sops` binary — records the
# argv it was invoked with and the plaintext it reads, then emits a
# deterministic (fake) ciphertext to stdout so the sink test can assert on
# all three without a real sops binary or age key.
# Like sops, it opens the file named by its last argument (/dev/stdin) by
# path. On Linux that open fails when stdin is a socket, which is what Node
# hands a child, so reading fd 0 directly here would hide that failure.
printf '%s\n' "$*" > "$SOPS_CAPTURE_DIR/args"
for file in "$@"; do :; done
cat "$file" > "$SOPS_CAPTURE_DIR/stdin" || exit 2
printf 'ENCRYPTED\n'
cat "$SOPS_CAPTURE_DIR/stdin"
