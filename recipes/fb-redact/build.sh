TERMUX_PKG_HOMEPAGE=https://github.com/tuncxay/termux-repo
TERMUX_PKG_DESCRIPTION="Freebuff-Architect uyumlu gizlilik maskeleme (redact) CLI araci"
TERMUX_PKG_LICENSE="MIT"
TERMUX_PKG_MAINTAINER="@tuncxay"
TERMUX_PKG_VERSION=1.0.0
TERMUX_PKG_PLATFORM_INDEPENDENT=true
TERMUX_PKG_BUILD_IN_SRC=true
termux_step_make_install() {
    install -Dm700 "$TERMUX_PKG_BUILDER_DIR/fb-redact" "$TERMUX_PREFIX/bin/fb-redact"
}
# Bulut derleme tetikleyici
# Tetikleyici 2
# Tetikleyici 3
# Tetikleyici 4
# Tetikleyici 5
# Tetikleyici 6
# Kesin cozum tetikleyici
# Final tetikleyici
