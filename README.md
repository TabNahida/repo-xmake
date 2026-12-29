# Repo Xmake
My own xmake repo

## Use this repo

Run this command on your shell
```sh
xmake repo --add tab-repo https://github.com/TabNahida/repo-xmake.git
```
or Add this line to your xmake.lua
```lua
add_repositories("tab-repo https://github.com/TabNahida/repo-xmake.git")
```

## PACE

[PACE](https://github.com/TabNahida/PACE) is a C++20 coroutine networking library. This repository holds the
package recipe for stable PACE releases through 1.4.1. Only final releases are listed.
Use xmake 2.9.8 or newer and a C++20 compiler.

```lua
add_repositories("tab-repo https://github.com/TabNahida/repo-xmake.git")
add_requires("pace 1.4.1", {configs = {tls = true, dns = true, http2 = true, http3 = true}})

target("app")
    set_kind("binary")
    set_languages("c++20")
    add_files("src/*.cpp")
    add_packages("pace")
```

To test an unreleased fix, replace the version in `add_requires` with the full 40-character
Git commit ID. Use the repository qualifier to select this recipe. For example, the
following pins the source commit of 1.4.1 and keeps `add_packages("pace")` unchanged.

```lua
local revision = "bf7ff8c4e3d885476eb7c4645b813eb08d428f20"
add_requires("tab-repo@pace " .. revision, {alias = "pace"})
```

To test a prerelease, request its Git tag explicitly, e.g.
`add_requires("tab-repo@pace 1.0.0-rc.1", {alias = "pace"})`.

For [peer connections](https://github.com/TabNahida/PACE/blob/v1.4.1/docs/tutorial/20-peers.md), use
`add_requires("pace 1.4.1", {configs = {webrtc = true}})`. The peer options and optional Botan
supplement require PACE 1.3.0 or later. Rebuild gateway consumers for PACE 1.3.7 because
`reverse_proxy_options` and the `request_observer` virtual interface changed.
When upgrading from before 1.3.4, rebuild HTTP consumers as well.
If you used a four-element structured binding for `request_outcome`, switch to named fields.

[Dynamic HTTP routing](https://github.com/TabNahida/PACE/blob/v1.4.1/docs/reference/http/router.md#router_options)
is opt-in with `pace::http::router routes({.dynamic = true})`. Static routing remains the default.
For [routed proxy caching](https://github.com/TabNahida/PACE/blob/v1.4.1/docs/reference/gateway/README.md#application-routing-and-connection-reuse),
set a nonzero cache capacity and return an explicit `upstream_route::cache_scope` after authorization.
Neither feature requires a new xmake option.

PACE 1.3.5 adds a fixed upstream virtual host. Set `reverse_proxy_options::upstream_authority` to a host
and optional port, such as `"backend:8080"`. Leave `preserve_host` off. The upstream URL still controls
the connection address and TLS verification name.

Since PACE 1.3.6, set `options.relay_threshold = 131072` in a `reverse_proxy_options` object
to relay large fixed-length responses on the direct POSIX HTTP/1.1 path. The threshold defaults to zero.
After relay starts, a truncated response closes the connection. Keep buffering if you need to return 502 instead.

PACE 1.3.7 adds `options.http1_response_headers` to edit the filtered final origin headers
while preserving bounded relay. Register the native proxy handler directly.
Override [`request_observer::finish_http1`](https://github.com/TabNahida/PACE/blob/v1.4.1/docs/reference/gateway/README.md#listener-addresses-and-observation)
to receive the byte counts accepted by downstream TCP on completion or abort. Existing observers
can continue implementing `finish`. Both features use the default HTTP/1 module.

PACE 1.3.8 improves [HTTP/2 streaming](https://github.com/TabNahida/PACE/blob/v1.4.1/docs/reference/http2/README.md#flow-control)
over TLS and cleartext prior knowledge. Enable `http2 = true` and add `tls = true` for HTTPS.
Both improvements apply automatically. The core [network module](https://github.com/TabNahida/PACE/blob/v1.4.1/docs/reference/net/README.md)
also includes IP address, prefix and host/port codecs, dual-stack UDP interface binding and Unix
domain byte streams with peer credentials on supported platforms. These features need no extra configs.

PACE 1.3.9 adds `pace::net::ip_address::from_bytes()` to the core package for 4 or 16 network-order
octets. It also reduces redundant epoll registrations when streaming a fixed-length HTTP/1.1
response to an HTTP/2 client on Linux. Both changes use the existing package options.

PACE 1.3.10 improves HTTP/2 response scheduling and QUIC BBRv1 recovery after traffic changes direction.
PACE 1.3.11 keeps BBRv1 bandwidth history across application-limited rounds. With QUIC enabled,
[`stream::drain_to(max_pending)`](https://github.com/TabNahida/PACE/blob/v1.4.1/docs/reference/quic/README.md)
lets a bulk writer wait for outstanding stream data to fall to a chosen limit.

PACE 1.4.0 adapts QUIC loss detection to reordering and interleaves queued streams. HTTP/2 servers
can gather up to 128 KiB of ready output across TLS 1.3 streams. Rebuild PACE, libraries and applications
together because the layout of `quic::cc::cubic` changed. See the
[upgrade guide](https://github.com/TabNahida/PACE/blob/v1.4.1/docs/migration/1.3-to-1.4.md).

PACE 1.4.1 reduces work for HTTP/1.1 upstream connection reuse and h2c server wakeups on Linux epoll.
It also fixes the installed HTTP/2 headers for builds without TLS.

The [paced gateway](https://github.com/TabNahida/PACE/releases/tag/v1.4.1) is distributed separately.

[Named segments and wildcards](https://github.com/TabNahida/PACE/blob/v1.4.1/docs/reference/http/router.md)
such as `/users/:id` and `/files/*` work by default. For inline constraints such as
`/users/{id:[0-9]{2,4}}` and explicit `get_regex` routes, enable RE2 in the PACE requirement.

```lua
add_requires("pace 1.4.1", {configs = {http_regex = true}})
```

Each module is a config. The runtime, TCP and UDP are always included. HTTP/1.1, WebSocket and the unified HTTP
client are enabled by default.

| Config | Default | Effect |
|:--|:--|:--|
| `http_client` | `true` | Unified URL calls and per-origin pooling when any HTTP protocol is enabled |
| `http_regex` | `false` | RE2 routes and inline constraints. Adds RE2 and exports `PACE_HAS_HTTP_REGEX` for PACE 1.3.3 and newer. |
| `http1` | `true` | HTTP/1.0 and HTTP/1.1, `http::app` and the gateway services |
| `websocket` | `true` | WebSocket |
| `tls` | `false` | PACE TLS 1.2/1.3 and ECH |
| `dns` | `false` | Native asynchronous DNS |
| `p2p` | `false` | Standalone UDP ICE, TURN/UDP and direct TCP. Raw payloads are plaintext. |
| `webrtc` | `false` | Experimental WebRTC DataChannels. Enables P2P and DNS. |
| `mldsa_backend` | `"native"` | Choose `"botan"` for deterministic ML-DSA-65 signing with the selected crypto provider. Requires TLS, QUIC, P2P or WebRTC. |
| `proxy` | `false` | SOCKS5 server and outbound proxy chains, enables DNS |
| `socks5_gssapi` | `false` | Enables the proxy with system Kerberos GSS-API or SSPI |
| `quic` | `false` | QUIC, enables PACE TLS |
| `http2` | `false` | HTTP/2 |
| `http3` | `false` | HTTP/3, enables QUIC |
| `webtransport` | `true` | WebTransport when HTTP/3 is enabled, starting with 1.1.0 |
| `crypto` | `"openssl"` | `"openssl"`, `"aws-lc"` or `"openssl4"` (from 1.1.0, except Windows ARM64) |
| `certificate_compression` | `"none"` | `"zlib"` or `"brotli"` for TLS 1.3 |
| `uring` | `false` | Linux io_uring socket backend |
| `modules` | `false` | C++ named modules (`import pace;`) |
| `resource_profile` | `"throughput"` | PACE 1.2 also accepts `"low-memory"`, `"low-cpu"` and `"balanced"`. Each context can override this default. |
| `profiling` | `false` | Intrusive per-thread stage timings |
| `cxxstandard` | `"cxx20"` | `"cxx20"`, `"cxx23"` or `"cxxlatest"`; build PACE with the standard your application uses |

`add_packages("pace")` supplies the include path, the `PACE_HAS_<MODULE>` definitions, the libraries in link order
and the system libraries. See PACE's
[installation tutorial](https://github.com/TabNahida/PACE/blob/main/docs/tutorial/01-install-and-first-program.md)
and [build options](https://github.com/TabNahida/PACE/blob/main/docs/reference/build-options.md).

PACE 1.0 implements TLS, QUIC, HTTP/2 and HTTP/3 itself and uses OpenSSL's libcrypto or AWS-LC only for
cryptographic primitives. On Windows ARM64, OpenSSL needs xmake-repo's `openssl3` recipe with the stack-probe fix of
[xmake-io/xmake-repo#11401](https://github.com/xmake-io/xmake-repo/pull/11401) (run `xrepo update-repo` on an older
checkout): the `/Gs0` it used before
[miscompiles OpenSSL on that target](https://github.com/TabNahida/PACE/blob/main/docs/contributing/windows-arm64-openssl.md).

### Optional Botan dependency

Only `mldsa_backend = "botan"` pulls in `pace-botan`. It inherits the xmake-repo `botan` recipe
and pins the Botan 3.14.0 release archive for the public ML-DSA signing context API.
The default backend needs no Botan package. Select the option on `pace` directly.

### Earlier releases

Pin a release with `add_requires("pace 0.6.1")`. The 0.x releases support the configs `http1`, `websocket`, `tls`,
`dns`, `quic`, `http2`, `http3`, `uring` (0.5.0+), `modules` (0.6.0+), `quic_backend` (0.6.0+: `ngtcp2` or
`openssl`) and `profiling`, and depend on c-ares, nghttp2, nghttp3 and OpenSSL. Their QUIC and HTTP/3 need a POSIX
platform, and their TLS is unavailable on Windows ARM64.
HTTP coroutine functions in 0.4.0 to 0.6.1 use the `async_` prefix. See the
[0.6.1 tutorial](https://github.com/TabNahida/PACE/blob/v0.6.1/docs/tutorial/00-quick-start.md).
