-- Match the release archive and minimum version pinned by PACE for ML-DSA contexts.
package("pace-botan")
    set_base("botan")
    set_urls("https://botan.randombit.net/releases/Botan-$(version).tar.xz")
    add_versions("3.14.0", "c22d66a08cd3c6dae683bdcb8384beaa9e2cbd75821e19a270047030fbe81ac7")
