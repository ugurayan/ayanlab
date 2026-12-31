#!/usr/bin/env bash
# Java 21+ zorunlu. JAVA_HOME (veya PATH'teki java) 21'den eskiyse macOS'ta JDK 21'e gec.
ensure_java21() {
  local java_bin="java"
  if [[ -n "${JAVA_HOME:-}" ]]; then
    java_bin="${JAVA_HOME}/bin/java"
  fi
  if "$java_bin" -version 2>&1 | grep -qE 'version "(2[1-9]|[3-9][0-9])'; then
    return 0
  fi
  local jdk=""
  if command -v /usr/libexec/java_home >/dev/null 2>&1; then
    jdk="$(/usr/libexec/java_home -v 21 2>/dev/null || true)"
  fi
  if [[ -z "$jdk" ]]; then
    echo "Java 21+ bulunamadi (JAVA_HOME=${JAVA_HOME:-unset}). JDK 21 kurup tekrar dene." >&2
    return 1
  fi
  export JAVA_HOME="$jdk"
  export PATH="$JAVA_HOME/bin:$PATH"
  echo "Java 21 kullaniliyor: $JAVA_HOME"
}
