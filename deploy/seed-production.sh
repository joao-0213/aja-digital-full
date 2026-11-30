#!/bin/sh
set -eu

for hash in "$DEMO_ADMIN_PASSWORD_HASH" "$DEMO_TEACHER_PASSWORD_HASH" "$DEMO_STUDENT_PASSWORD_HASH"; do
  if ! printf '%s\n' "$hash" | grep -Eq '^\$argon2id\$v=19\$m=16384,t=2,p=1\$[A-Za-z0-9+/]{22}\$[A-Za-z0-9+/]{43}$'; then
    echo 'Invalid demonstration password hash.' >&2
    exit 1
  fi
done

exec sh /opt/aja/demo/seed.sh
