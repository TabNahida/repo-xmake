-- PACE package for releases 0.1.0 through 1.x.
--   add_repositories("tab-repo https://github.com/TabNahida/repo-xmake.git")
--   add_requires("pace", {configs = {tls = true, http2 = true}})
-- Each module is a config, like Boost's. The libraries keep their pace_ prefix (libpace_http1.a).
-- PACE's package workflow sets PACE_PACKAGE_SOURCEDIR to build its checked-out commit with this recipe.

-- Xmake may parse a Git revision starting with digits as a semantic version.
-- Apply historical module settings only to version requests.
local function release_version(package)
    local commit = package:commit()
    if os.getenv("PACE_PACKAGE_SOURCEDIR") or (commit and #commit == 40 and commit:match("^%x+$")) then
        return nil
    end
    return package:version()
end

-- The source override and full Git commits use the current module layout.
local function release_0x(package)
    local version = release_version(package)
    return version and version:lt("1.0.0-alpha.1")
end

-- Early 1.0 tags retain their original engine options.
local function legacy_version(package)
    local version = release_version(package)
    return version and version:le("1.0.0-beta.1")
end

local function since_1_1(package)
    local version = release_version(package)
    return not version or version:ge("1.1.0-rc.1")
end

local function provider_name(package)
    local crypto = package:config("crypto")
    return (crypto == "aws-lc" or crypto == "openssl4") and crypto or "openssl3"
end

local function selected_quic_backend(package)
    local value = package:config("quic_backend")
    return (value == "auto") and "" or value
end

package("pace")
    set_homepage("https://github.com/TabNahida/PACE")
    set_description("Parallel Async Coroutine Engine: C++20 coroutine networking from sockets to HTTP/3.")
    set_license("MIT")

    add_urls("https://github.com/TabNahida/PACE/archive/refs/tags/v$(version).tar.gz",
             "https://github.com/TabNahida/PACE.git")
    add_versions("0.1.0", "38ff58ebb3a3d529d720a102238fc8c03c16123998130effe96ba6528210f8a9")
    add_versions("0.1.1", "2311af9f7c67c75fc83ad923a996924b93e640dfba6665cf2a8c62aea3d6de80")
    add_versions("0.2.0", "f909829aa3f6ba430b4cd772f66a091ad8e142e0919693a9749f066d780460fb")
    add_versions("0.3.0", "b55a2ffeb917295159de7c8e753a7c8735a51a3ab7429612dde1a0f5b526a831")
    add_versions("0.3.1", "8688313d3051cfa9f034ae1ec34d0def94677754fb4336ccf7881ebfa3b95d39")
    add_versions("0.4.0", "46957eec8edaecc1d0806810f9114a8bfd3af685dad44018579288151afbeed6")
    add_versions("0.5.0", "cb5e24bb2fbf0667d5783afa46b9ede52f6dcbf74fb4920551eca0732126423b")
    add_versions("0.6.0", "0e3ef6b154c0727c4eff241d1ad94df953465848e499d35d121ac04ac81317ec")
    add_versions("0.6.1", "d321789bc9c4156098ad8f638584a3fb75e880d548f4643d5b60bd6a823712ee")
    add_versions("1.0.0", "0af1f0854d74e16d176fce65557fb277d59b07105288b61ebbd84a18f24fa1c0")
    add_versions("1.1.0", "336631509aeedf3d9cb09862b4f74f92e6cc7511d9fd13cf3b574cd371766c6c")
    add_versions("1.1.1", "55ae924773b16646a5512b37a6c6fb4cf763e85ad84ee85c46f88a19ef7340a8")
    add_versions("1.1.2", "10fadb11b3fce13304a962310b0d75850e846c8565647e6fd5a11dae5089ff87")
    add_versions("1.2.0", "35f573d0ea81500ea2184956e7aa5135a5b79a0e682731839516909583f85e3b")
    add_versions("1.2.1", "59435a5fa60ce23c58f2eff9d710206ec1861f7665eedfa32f37e288b5248db2")
    add_versions("1.2.2", "1da36ad66257f12a5364a6cde17ef433f0b60f3143c984b0810b1e0d0a6d2645")
    add_versions("1.2.3", "83e801414fb58451d5af3d64307bb7368057cdb9ed003b23d9924715a4b6ef98")
    add_versions("1.3.0", "8690ab445d206eb8ac7a857412cdfe1345d05a95c3ae7eebb5303bbeb6f05e21")
    add_versions("1.3.1", "60a009e93f842707dc9d1834d528fb8fea7e238b54ec3f24176d6667aa59696a")
    add_versions("1.3.2", "539b424a531dc518dd4e1586ea92e696a9f0b741e309bf80215c1d6b098e4f5a")
    add_versions("1.3.3", "1728ec18ebe232e26c8fcb35ed6f80149dc0c88477555bcd3cdd847df6f76ef5")
    add_versions("1.3.4", "239faad5936ae130852f985654d11e91e764750d8ca18a9170c6ce5f076d5196")
    add_versions("1.3.5", "40b6947d3d61f73eab84400f9d394500458910624ec59064370a79891e09f937")
    add_versions("1.3.6", "01962baa538396baba54f8487ffeae892efa440f5b8854da931fbde948b667ae")
    add_versions("1.3.7", "6fd3846ed1a6d9268114f8160e68843b4b0631c1a336bb1df189d7b71c7ff5fd")
    add_versions("1.3.8", "5e9b767219b8fc1a64c8460333c2620316391cc054f1340f8a50e884aa38c4d7")
    add_versions("1.3.9", "0334dfdfed3a72a89935a2a5be218ec754ac3b00bd1237193e3cbf3f3fdf0ae7")
    add_versions("1.3.10", "88946fb9cb65db73bea0692354d26b200188c03fd26b980988b9e16c9347ac3e")
    add_versions("1.3.11", "fbc738b4c51326af98248eafe018873362a056768ac2af0ed4e6ddd4f70389cd")
    add_versions("1.4.0", "9c7bc5f71f8b85565881974ad7fcaa89a2a1ef3d06ab0dc536ba811eefea206c")
    add_versions("1.4.1", "735266c9c884a9b52d138abc232c03ef20c87cdb02cfe814dcd27581e2cede29")

    -- CI installs the checked-out commit instead of a published version.
    if os.getenv("PACE_PACKAGE_SOURCEDIR") then
        set_sourcedir(os.getenv("PACE_PACKAGE_SOURCEDIR"))
    end

    add_configs("shared", {description = "Build shared libraries.", default = false, type = "boolean", readonly = true})
    add_configs("cxxstandard", {description = "C++ standard to build PACE with; match the consumer's.", default = "cxx20", values = {"cxx20", "cxx23", "cxxlatest"}})
    add_configs("http_client", {description = "Unified client for the enabled HTTP protocols.", default = true, type = "boolean"})
    add_configs("http_regex", {description = "RE2 HTTP routes and inline path constraints (PACE >= 1.3.3).", default = false, type = "boolean"})
    add_configs("http1", {description = "HTTP/1.0 and HTTP/1.1, including the gateway services.", default = true, type = "boolean"})
    add_configs("websocket", {description = "WebSocket.", default = true, type = "boolean"})
    add_configs("tls", {description = "TLS streams over the selected crypto provider.", default = false, type = "boolean"})
    add_configs("native_tls", {description = "Historical TLS option (through beta.1). Use tls with current PACE.", default = ""})
    add_configs("dns", {description = "Native asynchronous DNS resolver.", default = false, type = "boolean"})
    add_configs("p2p", {description = "Enable standalone UDP ICE, TURN/UDP and direct TCP peers (PACE >= 1.3.0).", default = false, type = "boolean"})
    add_configs("webrtc", {description = "Enable experimental WebRTC DataChannels with P2P and DNS (PACE >= 1.3.0).", default = false, type = "boolean"})
    add_configs("proxy", {description = "SOCKS5 and outbound proxy chains.", default = false, type = "boolean"})
    add_configs("socks5_gssapi", {description = "SOCKS5 GSS-API.", default = false, type = "boolean"})
    add_configs("quic", {description = "QUIC (http3 enables it too).", default = false, type = "boolean"})
    add_configs("quic_backend", {description = "QUIC transport; native also runs on Windows.", default = "", values = {"", "auto", "ngtcp2", "openssl", "native"}})
    add_configs("http2", {description = "HTTP/2.", default = false, type = "boolean"})
    add_configs("http2_backend", {description = "HTTP/2 engine.", default = "", values = {"", "native", "nghttp2"}})
    add_configs("http3", {description = "HTTP/3.", default = false, type = "boolean"})
    add_configs("webtransport", {description = "WebTransport over HTTP/3 when http3 is enabled (PACE 1.1.0-rc.1 and newer).", default = true, type = "boolean"})
    add_configs("http3_backend", {description = "HTTP/3 engine.", default = "", values = {"", "native", "nghttp3"}})
    add_configs("mldsa_backend", {description = "Provider for deterministic ML-DSA-65 signing (PACE >= 1.3.0).", default = "native", values = {"native", "botan"}})
    add_configs("crypto", {description = "Cryptographic provider; openssl4 needs PACE 1.1.0-rc.1 and newer.", default = "openssl", values = {"openssl", "openssl4", "aws-lc"}})
    add_configs("certificate_compression", {description = "Native TLS 1.3 certificate compression codecs: none, or zlib, brotli and zstd separated by commas in the server's order of preference.", default = "none"})
    add_configs("uring", {description = "Linux io_uring socket backend.", default = false, type = "boolean"})
    add_configs("modules", {description = "The C++20 named module (import pace).", default = false, type = "boolean"})
    add_configs("resource_profile", {description = "Default reactor resource profile (PACE 1.2).", default = "throughput",
                                     values = {"throughput", "low-memory", "low-cpu", "balanced"}})
    add_configs("profiling", {description = "Intrusive per-thread stage timings.", default = false, type = "boolean"})

    on_load(function (package)
        -- Only stable archives are listed. An explicitly requested prerelease
        -- resolves through Git, where PACE's tags are prefixed with v.
        local ref = package:branch()
        if ref and ref:match("^%d+%.%d+%.%d+%-[%w%.%-]+$") then
            package:version_set("v" .. ref, "branch")
        end
        local version = release_version(package)
        if package:config("http_regex") then
            if version and version:lt("1.3.3") then
                raise("package(pace): http_regex requires PACE >= 1.3.3")
            end
            package:add("deps", "re2 2026.12.08", {system = false})
            package:add("defines", "PACE_HAS_HTTP_REGEX")
        end
        local webrtc = package:config("webrtc")
        local p2p = package:config("p2p") or webrtc
        local botan = package:config("mldsa_backend") == "botan"
        if (p2p or botan) and version and version:lt("1.3.0") then
            raise("package(pace): p2p, webrtc and mldsa_backend = botan require PACE >= 1.3.0")
        end
        if package:config("resource_profile") ~= "throughput" and version and version:lt("1.2.0-alpha.1") then
            raise("package(pace): low-memory, low-cpu and balanced need PACE 1.2")
        end
        if version and version:le("1.0.0-beta.2")
            and package:is_plat("android", "iphoneos") then
            raise("package(pace): Android and iOS need a PACE release after 1.0.0-beta.2")
        end
        if release_0x(package) then
            for _, name in ipairs({"proxy", "socks5_gssapi"}) do
                assert(not package:config(name), "package(pace): " .. name .. " requires PACE 1.0")
            end
            assert(package:config("crypto") == "openssl", "package(pace): crypto = aws-lc requires PACE 1.0")
            assert(package:config("certificate_compression") == "none", "package(pace): certificate_compression requires PACE 1.0")
            assert(package:config("native_tls") == "" and package:config("http2_backend") == "" and
                   package:config("http3_backend") == "" and selected_quic_backend(package) ~= "native",
                   "package(pace): engine selection other than quic_backend = ngtcp2/openssl requires PACE 1.0")
            if package:config("uring") then
                assert(package:is_plat("linux") and package:version():ge("0.5.0"),
                       "package(pace): uring requires Linux and PACE >= 0.5.0")
                package:add("deps", "liburing 2.12")
                package:add("defines", "PACE_HAS_IO_URING")
            end
            local quic = package:config("quic") or package:config("http3")
            if quic and package:is_plat("windows", "mingw") then
                raise("PACE QUIC/HTTP3 before 1.0 require a POSIX platform")
            end
            if package:is_plat("windows") and package:is_arch("arm64") and package:config("tls") then
                raise("package(pace): TLS on Windows ARM64 requires PACE 1.0 or newer")
            end
            if package:config("tls") or quic then
                package:add("deps", "openssl3 3.5.7")
            end
            local modern = package:version():ge("0.6.0")
            if package:config("modules") then
                assert(modern, "package(pace): named modules require PACE >= 0.6.0")
                package:add("links", "pace_module")
            end
            if quic and selected_quic_backend(package) ~= "openssl" then
                if modern then
                    package:add("deps", "ngtcp2 1.26.0", {configs = {openssl = "openssl3"}})
                    package:add("defines", "PACE_QUIC_NGTCP2")
                else
                    assert(selected_quic_backend(package) == "", "package(pace): ngtcp2 requires PACE >= 0.6.0")
                end
            end
            if package:config("dns") then
                package:add("deps", "c-ares 1.34.8")
            end
            if package:config("http2") then
                package:add("deps", "nghttp2 1.70.0")
            end
            if package:config("http3") then
                package:add("deps", "nghttp3 v1.18.0")
            end

            -- Static libraries must precede the PACE modules they depend on.
            for _, name in ipairs({"http3", "http2", "http1", "websocket", "quic", "tls", "dns"}) do
                if package:config(name) or (name == "quic" and quic) then
                    package:add("links", "pace_" .. name)
                    package:add("defines", "PACE_HAS_" .. name:upper())
                end
            end
            package:add("links", "pace_net", "pace_runtime")
            if package:config("profiling") then
                package:add("defines", "PACE_ENABLE_PROFILING")
            end
            if package:is_plat("windows", "mingw") then
                package:add("syslinks", "ws2_32", "bcrypt")
                package:add("defines", "WIN32_LEAN_AND_MEAN", "NOMINMAX", "_WIN32_WINNT=0x0A00")
            else
                package:add("syslinks", "pthread")
            end
            return
        end
        local quic = package:config("quic") or package:config("http3")
        local legacy = legacy_version(package)
        -- Early source tags predate the separate crypto and native DNS modules.
        local early_tls = legacy and version:le("1.0.0-alpha.2")
        local early_dns = legacy and version:le("1.0.0-alpha.3")
        if early_dns and package:config("dns") then
            package:add("deps", "c-ares 1.34.8")
        end
        local alpha5 = legacy and package:version():le("1.0.0-alpha.5")
        local alpha6 = legacy and package:version():le("1.0.0-alpha.6")
        local quic_backend = selected_quic_backend(package)
        if not legacy then
            assert(package:config("native_tls") == "",
                   "package(pace): native_tls was removed; enable tls and omit native_tls")
            for _, protocol in ipairs({"quic", "http2", "http3"}) do
                local value = protocol == "quic" and quic_backend or package:config(protocol .. "_backend")
                assert(value == "",
                       "package(pace): " .. protocol .. "_backend was removed; enable " .. protocol .. " instead")
            end
        end
        if early_tls then
            assert(package:config("crypto") == "openssl" and package:config("native_tls") ~= true
                   and quic_backend ~= "native" and package:config("certificate_compression") == "none",
                   "package(pace): native TLS, native QUIC, AWS-LC and certificate compression need PACE 1.0.0-alpha.3 or newer")
        end
        if quic_backend == "" then quic_backend = "ngtcp2" end
        if package:config("crypto") == "openssl4" then
            assert(since_1_1(package), "package(pace): crypto = openssl4 requires PACE 1.1.0-rc.1 or newer")
            -- xmake-repo's openssl4 recipe lacks the Windows ARM64 stack-probe correction of openssl3; PACE refuses it too.
            if package:is_plat("windows") and package:is_arch("arm64") then
                raise("package(pace): crypto = openssl4 is not supported on Windows ARM64; use openssl or aws-lc")
            end
        end
        local native_quic = quic and (not legacy or quic_backend == "native")
        local native_tls = legacy and (package:config("native_tls") == true or native_quic)
        local tls = package:config("tls") or (not legacy and quic)
        local crypto = tls or native_tls or p2p
        if quic and not native_quic then
            if package:is_plat("windows", "mingw") then
                raise("package(pace): ngtcp2 and OpenSSL QUIC need a POSIX platform; set quic_backend = \"native\"")
            end
            if package:config("crypto") == "aws-lc" then
                raise("package(pace): ngtcp2 and OpenSSL QUIC need OpenSSL; set quic_backend = \"native\" for AWS-LC")
            end
        end

        if botan then
            assert(crypto, "package(pace): mldsa_backend = botan requires TLS, QUIC, P2P or WebRTC")
            package:add("deps", "pace-botan 3.14.0", {system = false, configs = {minimal = true, modules = {"ml_dsa", "system_rng", "hex"}}})
        end
        if crypto or quic then
            local provider = provider_name(package)
            local settings = {private = not legacy}
            if provider == "aws-lc" then
                settings.system = false
            end
            local version = ({["aws-lc"] = " v5.12.0", openssl4 = " 4.0.3"})[provider] or " 3.5.7"
            package:add("deps", provider .. version, settings)
        end
        if quic and not native_quic and (quic_backend == "ngtcp2" or native_tls) then
            package:add("deps", "ngtcp2 1.26.0", {configs = {openssl = "openssl3"}})
        end
        if legacy and package:config("http2") and (alpha5 or package:config("http2_backend") == "nghttp2") then
            package:add("deps", "nghttp2 1.70.0")
        end
        if legacy and package:config("http3") and (alpha6 or package:config("http3_backend") == "nghttp3") then
            package:add("deps", "nghttp3 v1.18.0")
        end
        if package:config("uring") then
            assert(package:is_plat("linux"), "package(pace): uring requires Linux")
            package:add("deps", "liburing 2.12")
            package:add("defines", "PACE_HAS_IO_URING")
        end
        local compression = package:config("certificate_compression")
        if (native_tls or (not legacy and tls)) and compression ~= "none" then
            local versions = {zlib = "zlib v1.3.2", brotli = "brotli v1.2.1", zstd = "zstd v1.5.7"}
            local codecs = compression:split(",", {plain = true})
            -- Releases through beta.2 build a single zlib or brotli codec.
            local single = version and version:le("1.0.0-beta.2")
            assert(not single or (#codecs == 1 and codecs[1] ~= "zstd"),
                   "package(pace): several certificate compression codecs or zstd need a PACE release after 1.0.0-beta.2")
            for _, codec in ipairs(codecs) do
                assert(versions[codec], "package(pace): certificate_compression takes none or a comma-separated list of zlib, brotli and zstd")
                package:add("deps", versions[codec])
            end
        end

        -- Dependents before their dependencies, as xmake/targets.lua links them.
        local proxy = not alpha5 and (package:config("proxy") or package:config("socks5_gssapi"))
        local enabled = {
            module = package:config("modules"),
            http_client = not alpha5 and package:config("http_client") and (package:config("http1") or package:config("http2") or package:config("http3")),
            webtransport = since_1_1(package) and package:config("webtransport") and package:config("http3"),
            http3 = package:config("http3"),
            http2 = package:config("http2"),
            http1 = package:config("http1"),
            websocket = package:config("websocket"),
            quic = quic,
            dns_encrypted = not early_dns and package:config("dns") and (native_tls or (not legacy and tls)),
            proxy = proxy,
            webrtc = webrtc,
            p2p = p2p,
            dns = package:config("dns") or proxy or webrtc,
            tls = tls,
            tls_native = native_tls,
            crypto = crypto and not early_tls,
        }
        for _, name in ipairs({"module", "http_client", "websocket", "http1", "dns_encrypted", "webtransport", "proxy", "http3", "http2",
                               "quic", "webrtc", "p2p", "dns", "tls", "tls_native", "crypto"}) do
            if enabled[name] then
                package:add("links", "pace_" .. name)
                if name == "tls_native" then
                    package:add("defines", "PACE_HAS_NATIVE_TLS")
                elseif name ~= "module" then
                    package:add("defines", "PACE_HAS_" .. name:upper())
                end
            end
        end
        if enabled.dns_encrypted and not alpha6 then
            if enabled.http3 or (enabled.http2 and enabled.tls) then
                package:add("defines", "PACE_HAS_DOH")
            end
            if quic then
                package:add("defines", "PACE_HAS_DOQ")
            end
        end
        if not alpha5 then package:add("links", "pace_http") end
        package:add("links", "pace_net", "pace_runtime")
        if legacy and quic and quic_backend == "ngtcp2" then
            package:add("defines", "PACE_QUIC_NGTCP2")
        elseif legacy and native_quic then
            package:add("defines", "PACE_QUIC_NATIVE")
        end
        if proxy and package:config("socks5_gssapi") then
            package:add("defines", "PACE_HAS_SOCKS5_GSSAPI")
            if package:is_plat("macosx", "iphoneos") then package:add("frameworks", "GSS")
            elseif package:is_plat("windows", "mingw") then package:add("syslinks", "secur32")
            elseif package:is_plat("bsd") then package:add("syslinks", "gssapi")
            elseif package:is_plat("android") then raise("package(pace): socks5_gssapi is not available on Android")
            else package:add("syslinks", "gssapi_krb5") end
        end
        if package:config("profiling") then
            package:add("defines", "PACE_ENABLE_PROFILING")
        end

        if package:is_plat("macosx", "iphoneos") then
            if crypto then
                package:add("frameworks", "Security", "CoreFoundation")
            end
            if enabled.dns and package:is_plat("macosx") then
                package:add("frameworks", "SystemConfiguration", "CoreFoundation")
            end
            if enabled.dns and not legacy then
                package:add("syslinks", "resolv")
            end
        end
        if package:is_plat("windows", "mingw") then
            if crypto then
                package:add("syslinks", "crypt32")
            end
            if enabled.dns then
                package:add("syslinks", "iphlpapi", "advapi32")
            end
            package:add("syslinks", "ws2_32", "bcrypt")
            package:add("defines", "WIN32_LEAN_AND_MEAN", "NOMINMAX", "_WIN32_WINNT=0x0A00")
        elseif not package:is_plat("android") then
            -- Bionic's libc includes the threads API; the NDK has no separate libpthread.
            package:add("syslinks", "pthread")
            -- xmake 3.1.1 can place the static runtime before libpace in a
            -- consumer link. Rescan the archives after the PACE objects.
            if package:is_plat("linux") and package:has_runtime("c++_static") then
                package:add("syslinks", "libc++.a", "libc++abi.a")
            end
        end
    end)

    -- Export only the crypto portion of the private provider dependency. Keep its own link directories and
    -- platform libraries, and filter full archive paths for consumers using add_packages(..., {linkpath = true}).
    on_fetch(function (package, opt)
        if legacy_version(package) or opt.system then return end
        local info = package:find_package("xmake::pace", opt)
        if not info then return end
        local provider = package:dep(provider_name(package))
        if not provider then return info end
        local crypto = provider:fetch()
        if not crypto then return end
        for _, field in ipairs({"linkdirs", "syslinks", "frameworks"}) do
            info[field] = table.join(info[field], crypto[field])
        end
        for _, field in ipairs({"links", "libfiles"}) do
            for _, item in ipairs(table.wrap(crypto[field])) do
                local name = path.filename(item):lower():gsub("^lib", "")
                if name == "crypto" or name:match("^crypto[.%-_]") then
                    info[field] = table.join(info[field], {item})
                end
            end
        end
        return info
    end)

    on_install("linux", "macosx", "bsd", "windows", "mingw", "android", "iphoneos", function (package)
        if release_0x(package) then
            local configs = {cxxstandard = package:config("cxxstandard"), tests = false, examples = false, benchmarks = false,
                             components = false, scaling = false}
            for _, name in ipairs({"http1", "websocket", "tls", "dns", "quic", "http2", "http3", "profiling"}) do
                configs[name] = package:config(name)
            end
            if package:version():ge("0.5.0") then
                configs.uring = package:config("uring")
            end
            if package:version():ge("0.6.0") then
                configs.modules = package:config("modules")
                if selected_quic_backend(package) ~= "" then
                    configs.quic_backend = selected_quic_backend(package)
                end
            end
            import("package.tools.xmake").install(package, configs)
            return
        end
        local configs = {
            cxxstandard = package:config("cxxstandard"),
            tests = false,
            examples = false,
            benchmarks = false,
            components = false,
            scaling = false,
        }
        for _, name in ipairs({"http1", "websocket", "tls", "dns", "quic", "http2", "http3", "crypto",
                               "certificate_compression", "uring", "modules", "profiling"}) do
            configs[name] = package:config(name)
        end
        -- Older releases have the throughput defaults and do not recognize the new option.
        if package:config("resource_profile") ~= "throughput" then
            configs.resource_profile = package:config("resource_profile")
        end
        if since_1_1(package) then
            configs.webtransport = package:config("webtransport")
        end
        local legacy = legacy_version(package)
        if not legacy or package:version():gt("1.0.0-alpha.5") then
            configs.http_client = package:config("http_client")
            configs.proxy = package:config("proxy")
            configs.socks5_gssapi = package:config("socks5_gssapi")
        end
        if legacy then
            if package:version():le("1.0.0-alpha.2") then
                configs.crypto, configs.certificate_compression = nil, nil
            else
                configs.native_tls = package:config("native_tls") == true
            end
            for _, protocol in ipairs({"quic", "http2", "http3"}) do
                local name = protocol .. "_backend"
                local value = protocol == "quic" and selected_quic_backend(package) or package:config(name)
                if value ~= "" and (protocol == "quic" or
                   (protocol == "http2" and package:version():gt("1.0.0-alpha.5")) or
                   (protocol == "http3" and package:version():gt("1.0.0-alpha.6"))) then
                    configs[name] = value
                end
            end
        end
        if package:config("http_regex") then configs.http_regex = true end
        if package:config("p2p") then configs.p2p = true end
        if package:config("webrtc") then configs.webrtc = true end
        if package:config("mldsa_backend") == "botan" then configs.mldsa_backend = "botan" end
        import("package.tools.xmake").install(package, configs)
    end)

    on_test(function (package)
        if release_0x(package) then
            local gateway = package:version():ge("0.5.0") and 'pace::http::reverse_proxy proxy("/api", {"http://127.0.0.1:9000"});' or ""
            local prefix = package:version():ge("0.4.0") and "async_" or ""
            assert(package:check_cxxsnippets({test = ([[
                #include <pace/pace.hpp>
                void test() {
                    pace::io_context io;
                    pace::tcp::stream socket(io);
                #ifdef PACE_HAS_HTTP1
                    auto request = pace::http::%sget(io, pace::tcp::endpoint{"127.0.0.1", 8080});
                    %s
                #endif
                #ifdef PACE_HAS_WEBSOCKET
                    pace::websocket::stream websocket(std::move(socket), pace::websocket::role::client);
                #endif
                #ifdef PACE_HAS_TLS
                    pace::tls::context tls;
                #endif
                #ifdef PACE_HAS_DNS
                    (void)pace::dns::error_category();
                #endif
                #ifdef PACE_HAS_QUIC
                    pace::quic::context quic;
                #endif
                #ifdef PACE_HAS_HTTP2
                    auto http2 = pace::http2::%sexchange(pace::tcp::stream(io), "localhost", {});
                #endif
                #ifdef PACE_HAS_HTTP3
                    auto http3 = pace::http3::%sexchange(pace::quic::connection(io, quic), "localhost", {});
                #endif
                }
            ]]):format(prefix, gateway, prefix, prefix)}, {configs = {languages = "c++20"}}))
            return
        end
        if package:config("http_regex") then
            assert(package:check_cxxsnippets({routes = [[
                #ifndef PACE_HAS_HTTP_REGEX
                #error Missing public HTTP regex definition
                #endif
                void test() {
                    pace::http::router routes;
                    auto ok = [] { return pace::http::response{}; };
                    routes.get("/users/{id:[0-9]{2,4}}", ok);
                    routes.get_regex("/users/([0-9]+)", ok);
                }
            ]]}, {configs = {languages = "c++20"}, includes = "pace/http/router.hpp"}))
        end
        local quic_check = legacy_version(package) and
            "pace::io_context io; pace::quic::context config; pace::quic::connection quic(io, config);" or
            "pace::io_context io; pace::quic::connection quic(io, pace::tls::config{});"
        assert(package:check_cxxsnippets({test = [[
            void test() {
                pace::run([]() -> pace::task<void> { co_await pace::yield(); });
            #ifdef PACE_HAS_HTTP1
                pace::http::app app;
                app.get("/", [] { return pace::http::text("ok"); });
            #endif
            #ifdef PACE_HAS_P2P
                (void)pace::p2p::make_credentials();
            #endif
            #ifdef PACE_HAS_WEBRTC
                const std::byte der[]{std::byte{1}};
                (void)pace::webrtc::certificate_fingerprint(der);
            #endif
            #ifdef PACE_HAS_QUIC
                ]] .. quic_check .. "\n" .. [[
            #endif
            }
        ]]}, {configs = {languages = "c++20"}, includes = "pace/pace.hpp"}))
    end)
